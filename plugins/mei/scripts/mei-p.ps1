# mei-p.ps1 - the only way an MEI Claude session writes to the P drive.
#
# Usage:  mei-p.ps1 <verb> [arguments]
#   checkout <file>              Mode A: copy P to work\, register, set the P file read-only
#   publish  [file ...]          Mode A: copy accepted work\ copies to P (no argument: all of mine that differ)
#   reject   <file>              Mode A: drop the unpublished change, or roll back my last publish
#   checkin  [file ...]          Mode A: publish if needed, clear read-only, close the entry (no argument: all of mine)
#   open     <file> [xref ...]   Mode B: snapshot P (and the xrefs named) into work\, register
#   close    [file ...]          Mode B: snapshot P into work\ again, close the entry (no argument: all of mine)
#   rollback <file>              Mode B: put the opened snapshot back on P if P still matches the closed state
#   status   [start]             Open check-outs and sessions; "start" also closes my Mode B sessions left open
#   expire                       Expire idle entries now (every verb does this first)
#   log      <text>              Add a note to my activity file
#   release  [RELEASE.json]      Compare the installed plugins and the published instructions with the release
#
# Every verb prints exactly one line: "<verb> OK|REFUSED|FAIL|ERROR: <text>". The exit code is always 0.
# Behaviour is defined in the skill mei-document-control and the multi-user workflow page.
# Settings and the mode table are read from the skill mei-config at run time.
# The workspace is $env:MEI_WORKSPACE, or the nearest folder at or above the current folder that holds _mei\profile.json.

$ErrorActionPreference = 'Stop'
$script:Utf8 = New-Object System.Text.UTF8Encoding($false)
$script:Verb = ''
$script:Me = "$env:USERNAME"
$script:Pc = "$env:COMPUTERNAME"
$script:SyncDeadline = $null

function Say([string]$status, [string]$text) {
  $t = ($text -replace '[\r\n]+', ' ').Trim()
  Write-Output ("{0} {1}: {2}" -f $script:Verb, $status, $t)
}

function Now { (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz') }

function Short([string]$h) { if ($h) { 'sha256:' + $h.Substring(0, 12) } else { 'sha256:none' } }

function Hash-File([string]$p) { (Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash.ToLowerInvariant() }

function Hash-Text([string]$s) {
  $sha = [Security.Cryptography.SHA256]::Create()
  try { -join ($sha.ComputeHash($script:Utf8.GetBytes($s)) | ForEach-Object { $_.ToString('x2') }) } finally { $sha.Dispose() }
}

function Hash-Normalized([string]$p) {
  # Text files are hashed with CRLF turned into LF, so a checkout made with core.autocrlf=true still matches the release.
  $ext = [IO.Path]::GetExtension($p).ToLowerInvariant()
  $bytes = [IO.File]::ReadAllBytes($p)
  if ($ext -in '.md', '.json', '.csv', '.ps1', '.txt', '.yml', '.yaml') {
    $bytes = $script:Utf8.GetBytes(($script:Utf8.GetString($bytes) -replace "`r`n", "`n"))
  }
  $sha = [Security.Cryptography.SHA256]::Create()
  try { -join ($sha.ComputeHash($bytes) | ForEach-Object { $_.ToString('x2') }) } finally { $sha.Dispose() }
}

function To-Hash($o) {
  if ($null -eq $o) { return $null }
  if ($o -is [System.Management.Automation.PSCustomObject]) {
    $h = [ordered]@{}
    foreach ($p in $o.PSObject.Properties) { $h[$p.Name] = To-Hash $p.Value }
    return $h
  }
  if ($o -is [System.Collections.IEnumerable] -and $o -isnot [string]) { return , @($o | ForEach-Object { To-Hash $_ }) }
  return $o
}

function Read-Json([string]$p) { To-Hash ([IO.File]::ReadAllText($p, $script:Utf8) | ConvertFrom-Json) }

function Write-Json([string]$p, $obj) {
  $dir = Split-Path -Parent $p
  if (-not (Test-Path -LiteralPath $dir)) { $null = New-Item -ItemType Directory -Path $dir -Force }
  [IO.File]::WriteAllText($p, ($obj | ConvertTo-Json -Depth 8), $script:Utf8)
}

function New-ExclusiveJson([string]$p, $obj) {
  # Creates the file only if it does not exist. Returns $false if it already exists.
  $dir = Split-Path -Parent $p
  if (-not (Test-Path -LiteralPath $dir)) { $null = New-Item -ItemType Directory -Path $dir -Force }
  try { $fs = [IO.File]::Open($p, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None) }
  catch { if (Test-Path -LiteralPath $p) { return $false }; throw }
  try { $b = $script:Utf8.GetBytes(($obj | ConvertTo-Json -Depth 8)); $fs.Write($b, 0, $b.Length) } finally { $fs.Close() }
  return $true
}

function Copy-Exact([string]$src, [string]$dst) {
  $dir = Split-Path -Parent $dst
  if (-not (Test-Path -LiteralPath $dir)) { $null = New-Item -ItemType Directory -Path $dir -Force }
  if (Test-Path -LiteralPath $dst) { (Get-Item -LiteralPath $dst -Force).IsReadOnly = $false }
  [IO.File]::Copy($src, $dst, $true)
  (Get-Item -LiteralPath $dst -Force).IsReadOnly = $false
  $a = Hash-File $src; $b = Hash-File $dst
  if ($a -ne $b) { throw "copy of $src did not verify ($(Short $a) vs $(Short $b))" }
  return $b
}

function Set-ReadOnly([string]$p, [bool]$on) { (Get-Item -LiteralPath $p -Force).IsReadOnly = $on }

function Test-InUse([string]$p) {
  # True if an application holds the file open, or an Office owner file or AutoCAD lock file sits beside it.
  $dir = Split-Path -Parent $p; $name = Split-Path -Leaf $p
  $owners = @('~$' + $name)
  if ($name.Length -gt 2) { $owners += '~$' + $name.Substring(2) }
  $owners += [IO.Path]::ChangeExtension($name, '.dwl')
  foreach ($o in $owners) { if (Test-Path -LiteralPath (Join-Path $dir $o)) { return $true } }
  try { $fs = [IO.File]::Open($p, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::None); $fs.Close(); return $false } catch { return $true }
}

function Csv-Field($v) { $s = "$v"; if ($s -match '[",\r\n]') { '"' + ($s -replace '"', '""') + '"' } else { $s } }

function Log([string]$verb, [string]$rel, [string]$sha, [string]$result, [string]$note) {
  $f = Join-Path $script:Mei ("activity\{0}@{1}.csv" -f $script:Me, $script:Pc)
  $dir = Split-Path -Parent $f
  if (-not (Test-Path -LiteralPath $dir)) { $null = New-Item -ItemType Directory -Path $dir -Force }
  if (-not (Test-Path -LiteralPath $f)) { [IO.File]::WriteAllText($f, "time,user,computer,verb,relative_path,sha256,result,note`n", $script:Utf8) }
  $line = (@((Now), $script:Me, $script:Pc, $verb, $rel, $sha, $result, $note) | ForEach-Object { Csv-Field $_ }) -join ','
  [IO.File]::AppendAllText($f, $line + "`n", $script:Utf8)
}

# ---------- configuration ----------

function Read-Config {
  $cfg = Join-Path $PSScriptRoot '..\skills\mei-config\SKILL.md'
  if (-not (Test-Path -LiteralPath $cfg)) { throw "mei-config not found beside the script ($cfg)" }
  $settings = @{}; $rules = @(); $section = ''
  foreach ($l in [IO.File]::ReadAllLines($cfg, $script:Utf8)) {
    if ($l -match '^## (.+)$') { $section = $matches[1].Trim(); continue }
    if ($section -eq 'Settings' -and $l -match '^\|\s*([a-z_]+)\s*\|\s*(.+?)\s*\|\s*$') { $settings[$matches[1]] = ($matches[2] -replace '`', '').Trim() }
    if ($section -eq 'Mode table' -and $l -match '^\|\s*(.+?)\s*\|\s*(folder|extension)\s*\|\s*([AB])\s*\|') {
      $kind = $matches[2]; $mode = $matches[3]
      foreach ($m in [regex]::Matches($matches[1], '`([^`]+)`')) { $rules += , @($m.Groups[1].Value, $kind, $mode) }
    }
  }
  foreach ($k in 'checkout_stale_days', 'checkout_expiry_days', 'sync_wait_seconds', 'sharepoint_path_limit', 'excel_path_limit', 'library_url', 'default_mode') {
    if (-not $settings.ContainsKey($k)) { throw "mei-config has no setting $k" }
  }
  if ($rules.Count -eq 0) { throw 'mei-config has no mode table rows' }
  $script:Settings = $settings; $script:Rules = $rules
}

function Find-Workspace {
  if ($env:MEI_WORKSPACE) { $d = $env:MEI_WORKSPACE } else { $d = (Get-Location).Path }
  while ($d) {
    if (Test-Path -LiteralPath (Join-Path $d '_mei\profile.json')) { return (Resolve-Path -LiteralPath $d).Path }
    $parent = Split-Path -Parent $d
    if ($parent -eq $d) { break }
    $d = $parent
  }
  throw 'no project workspace here: no _mei\profile.json at or above the current folder (or set MEI_WORKSPACE)'
}

function Load-Project([bool]$needP) {
  $script:Ws = Find-Workspace
  $script:Mei = Join-Path $script:Ws '_mei'
  $script:Reg = Join-Path $script:Mei 'checkouts'
  $profile = Read-Json (Join-Path $script:Mei 'profile.json')
  if (-not $profile.nas_root) { throw 'profile.json has no nas_root (the P drive project root)' }
  $script:PRoot = ([string]$profile.nas_root).TrimEnd('\')
  $script:WsName = Split-Path -Leaf $script:Ws
  if ($needP -and -not (Test-Path -LiteralPath $script:PRoot)) { throw "P drive project root not reachable: $($script:PRoot)" }
}

function Mode-Of([string]$rel) {
  foreach ($r in $script:Rules) {
    $seg = $r[0].Trim('\') + '\'
    if ($r[1] -eq 'folder' -and ($rel.StartsWith($seg, [StringComparison]::OrdinalIgnoreCase) -or $rel.IndexOf('\' + $seg, [StringComparison]::OrdinalIgnoreCase) -ge 0)) { return $r[2] }
    if ($r[1] -eq 'extension' -and $rel.EndsWith($r[0], [StringComparison]::OrdinalIgnoreCase)) { return $r[2] }
  }
  return $script:Settings['default_mode']
}

function Rel-Of([string]$a) {
  $s = $a.Trim().Trim('"').Trim("'") -replace '/', '\'
  $work = Join-Path $script:Ws 'work'
  if ($s.StartsWith($script:PRoot + '\', [StringComparison]::OrdinalIgnoreCase)) { $s = $s.Substring($script:PRoot.Length + 1) }
  elseif ($s.StartsWith($work + '\', [StringComparison]::OrdinalIgnoreCase)) { $s = $s.Substring($work.Length + 1) }
  elseif ($s -match '^work\\') { $s = $s.Substring(5) }
  $s = $s.TrimStart('\')
  if (-not $s) { throw 'REFUSED:no file named' }
  if ($s -match '(^|\\)\.\.(\\|$)' -or $s -match ':' -or $s.StartsWith('\\')) { throw "REFUSED:not a path below the project root: $a" }
  return $s
}

function Targets($list) {
  # Accepts quoted paths, or one unquoted path with spaces split into several arguments.
  $list = @($list | Where-Object { "$_" -ne '' })
  if ($list.Count -eq 0) { return @() }
  if ($list.Count -gt 1) {
    $joined = Rel-Of ($list -join ' ')
    if (Test-Path -LiteralPath (Join-Path $script:PRoot $joined)) { return , @($joined) }
  }
  return , @($list | ForEach-Object { Rel-Of "$_" })
}

function Key-Of([string]$rel) { (Hash-Text $rel.ToLowerInvariant()).Substring(0, 16) }
function P-Of([string]$rel) { Join-Path $script:PRoot $rel }
function W-Of([string]$rel) { Join-Path (Join-Path $script:Ws 'work') $rel }
function Entry-Path([string]$key) { Join-Path $script:Reg "$key.json" }
function Prev-Of([string]$key, [string]$rel) { Join-Path (Join-Path $script:Reg "prev\$key") $rel }

function Conflict-Copies([string]$key) {
  if (-not (Test-Path -LiteralPath $script:Reg)) { return @() }
  @(Get-ChildItem -LiteralPath $script:Reg -File -Filter '*.json' | Where-Object { $_.Name -ne "$key.json" -and $_.Name.StartsWith($key, [StringComparison]::OrdinalIgnoreCase) } | ForEach-Object { $_.Name })
}

function Open-Entries {
  # Emits one object per open register entry: .path (the entry file) and .e (its content). Call it as @(Open-Entries).
  if (-not (Test-Path -LiteralPath $script:Reg)) { return }
  Get-ChildItem -LiteralPath $script:Reg -File -Filter '*.json' | Where-Object { $_.Name -match '^[0-9a-f]{16}\.json$' } | ForEach-Object { [pscustomobject]@{ path = $_.FullName; e = (Read-Json $_.FullName) } }
}

function Max-Path {
  # What Windows allows on this computer: 259 characters, or 32767 where long paths are enabled (read only; never changed here).
  try { $v = (Get-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem' -Name LongPathsEnabled -ErrorAction Stop).LongPathsEnabled } catch { $v = 0 }
  if ("$v" -eq '1') { return 32767 } else { return 259 }
}

function Path-Problem([string]$rel) {
  # Returns the reason a work copy or P path for $rel cannot be used, or '' if it can.
  $max = Max-Path
  foreach ($pair in @(@("work\$rel", (W-Of $rel)), @("P path of $rel", (P-Of $rel)))) {
    $full = $pair[1]
    if ($full.Length -gt $max) { return "$($pair[0]) would be $($full.Length) characters; Windows on this computer allows $max" }
    if ($max -eq 259 -and (Split-Path -Parent $full).Length -gt 247) { return "the folder of $($pair[0]) would be over 247 characters, the Windows folder limit on this computer" }
  }
  $url = $script:Settings['library_url'].TrimEnd('/') + '/' + $script:WsName + '/work/' + ($rel -replace '\\', '/')
  $sp = [uri]::UnescapeDataString(([uri]$url).AbsolutePath).Length
  if ($sp -gt [int]$script:Settings['sharepoint_path_limit']) { return "the SharePoint path of work\$rel would be $sp characters; SharePoint allows $($script:Settings['sharepoint_path_limit'])" }
  return ''
}

function Path-Note([string]$rel) {
  $w = W-Of $rel
  if ($rel -match '(?i)\.(xlsx|xlsm|xlsb|xls|csv)$' -and $w.Length -gt [int]$script:Settings['excel_path_limit']) { return "; note: Excel cannot open work\$rel at $($w.Length) characters (limit $($script:Settings['excel_path_limit'])): shorten the folder names" }
  return ''
}

function Sync-State([string]$p) {
  # OneDrive state of a file in the synced workspace: synced, pending, error, or unknown (not under a sync provider).
  try {
    $shell = New-Object -ComObject Shell.Application
    $item = $shell.NameSpace((Split-Path -Parent $p)).ParseName((Split-Path -Leaf $p))
    $v = $item.ExtendedProperty('System.StorageProviderState')
  } catch { return 'unknown' }
  if ($null -eq $v -or "$v" -eq '' -or [int]$v -eq 0) { return 'unknown' }
  switch ([int]$v) { 1 { 'synced' } 2 { 'synced' } 3 { 'synced' } 7 { 'error' } 8 { 'error' } 9 { 'error' } default { 'pending' } }
}

function Wait-Synced([string]$p) {
  # One wait budget per run, shared by every file, so a run never waits longer than sync_wait_seconds in all.
  $limit = [int]$script:Settings['sync_wait_seconds']
  if ($limit -le 0) { return 'not checked' }
  if ($null -eq $script:SyncDeadline) { $script:SyncDeadline = (Get-Date).AddSeconds($limit) }
  while ($true) {
    $s = Sync-State $p
    if ($s -ne 'pending') { return $s }
    if ((Get-Date) -gt $script:SyncDeadline) { return 'pending' }
    Start-Sleep -Seconds 3
  }
}

function Retire-Entry([string]$path, $e, [string]$sub, [string]$state, [string]$note) {
  $e.state = $state
  $e.retired_at = Now
  $e.retired_by = $script:Me
  if ($note) { $e.note = $note }
  if ($sub -eq 'expired' -and $e.owner -eq $script:Me) { $e.owner_told_at = Now }
  if ($sub -eq 'expired') { $dst = Join-Path $script:Reg ("expired\{0}_{1}.json" -f $e.key, (Get-Date).ToString('yyyyMMddHHmmss')) }
  else { $dst = Join-Path $script:Reg ("closed\{0}.json" -f $e.key) }
  Write-Json $dst $e
  Remove-Item -LiteralPath $path -Force
}

# ---------- Mode B snapshot used by close, status start and expiry ----------

function Snapshot-Close([string]$path, $e, [string]$state, [string]$note) {
  $changed = 0; $sync = @()
  foreach ($f in $e.files) {
    $p = P-Of $f.relative_path; $w = W-Of $f.relative_path
    if (-not (Test-Path -LiteralPath $p)) { throw "P file missing: $($f.relative_path)" }
    if (Test-Path -LiteralPath $w) {
      $sync += Wait-Synced $w
      $null = Copy-Exact $w (Prev-Of $e.key $f.relative_path)
    }
    $h = Copy-Exact $p $w
    $f.p_sha256 = $h
    if ($h -ne $f.p_sha256_open) { $changed++ }
    $sync += Wait-Synced $w
  }
  $e.closed_at = Now
  Retire-Entry $path $e 'closed' $state $note
  Log 'close' $e.relative_path ($e.files[0].p_sha256) $state $note
  $s = 'synced'
  if ($sync -contains 'pending') { $s = 'upload pending' } elseif ($sync -contains 'error') { $s = 'sync error' } elseif ($sync -contains 'unknown') { $s = 'sync not confirmed' }
  return @($changed, $s)
}

# ---------- expiry ----------

function Working-Days([datetime]$from) {
  # Whole working days (Monday to Friday) from the date of $from to today.
  $n = 0; $d = $from.Date.AddDays(1); $end = (Get-Date).Date
  while ($d -le $end) { if ($d.DayOfWeek -ne [DayOfWeek]::Saturday -and $d.DayOfWeek -ne [DayOfWeek]::Sunday) { $n++ }; $d = $d.AddDays(1) }
  return $n
}

function Activity-Of($e) {
  # Latest sign of work on an entry: the owner's last verb on it, a save of the Mode A work copy, or a save of a Mode B file on P.
  $t = [DateTimeOffset]::Parse([string]$e.last_activity).LocalDateTime
  if ($e.mode -eq 'A') { $cands = @(W-Of $e.relative_path) } else { $cands = @($e.files | ForEach-Object { P-Of $_.relative_path }) }
  foreach ($c in $cands) {
    if (Test-Path -LiteralPath $c) { $m = (Get-Item -LiteralPath $c -Force).LastWriteTime; if ($m -gt $t) { $t = $m } }
  }
  return $t
}

function Idle-Of($e) { Working-Days (Activity-Of $e) }

function Sweep {
  # Expires every entry idle for checkout_expiry_days working days, whoever runs the script. The owner's own
  # entries are left alone when the owner runs a verb that acts on files: running it is activity.
  $days = [int]$script:Settings['checkout_expiry_days']
  $done = @()
  foreach ($pe in @(Open-Entries)) {
    $path = $pe.path; $e = $pe.e
    if ($e.owner -eq $script:Me -and $script:Verb -notin 'status', 'expire') { continue }
    $idle = Idle-Of $e
    if ($idle -lt $days) { continue }
    try {
      if ($e.mode -eq 'A') {
        $p = P-Of $e.relative_path; $note = "idle $idle working days; work copy kept"
        if ((Test-Path -LiteralPath $p) -and (Hash-File $p) -eq $e.files[0].p_sha256) { Set-ReadOnly $p $false; $note += '; read-only cleared' }
        else { $note += '; P changed or missing, read-only left for document control' }
        Retire-Entry $path $e 'expired' 'expired' $note
        Log 'expire' $e.relative_path $e.files[0].p_sha256 'expired' $note
      } else {
        $null = Snapshot-Close $path $e 'expired' "idle $idle working days; closed by $($script:Me)"
      }
      $done += "$($e.relative_path) ($($e.owner))"
    } catch { $done += "$($e.relative_path) ($($e.owner)) could not expire: $($_.Exception.Message)" }
  }
  return , $done
}

# ---------- Mode A publish of one entry ----------

function Publish-One([string]$path, $e) {
  $rel = $e.relative_path; $p = P-Of $rel; $w = W-Of $rel; $f = $e.files[0]
  if (-not (Test-Path -LiteralPath $w)) { return @('refused', "$rel (work copy missing)") }
  if ($null -eq $f.p_sha256) {
    # A new file registered by checkout: P must still have no file there, and its folder must exist.
    if (Test-Path -LiteralPath $p) { return @('refused', "$rel (a file now exists at this P path; stop and tell the user)") }
    if (-not (Test-Path -LiteralPath (Split-Path -Parent $p))) { return @('refused', "$rel (the P folder no longer exists)") }
    $sync = Wait-Synced $w
    if ($sync -eq 'pending') { return @('refused', "$rel (work copy not yet uploaded by OneDrive; try again)") }
    if ($sync -eq 'error') { return @('refused', "$rel (OneDrive reports a sync error on the work copy)") }
    $h = Copy-Exact $w $p
    Set-ReadOnly $p $true
    $f.p_sha256 = $h; $e.published_at = Now; $e.publish_count = [int]$e.publish_count + 1; $e.last_activity = Now
    Write-Json $path $e
    $n = 'new file'; if ($sync -ne 'synced') { $n += "; $sync" }
    Log 'publish' $rel $h 'published' $n
    return @('published', "$rel $(Short $h) (new on P)")
  }
  if (-not (Test-Path -LiteralPath $p)) { return @('refused', "$rel (P file missing)") }
  $hp = Hash-File $p
  if ($hp -ne $f.p_sha256) { return @('refused', "$rel (P changed since check-out: $(Short $hp), expected $(Short $f.p_sha256); stop and tell the user)") }
  $hw = Hash-File $w
  if ($hw -eq $hp) { $e.last_activity = Now; Write-Json $path $e; return @('unchanged', $rel) }
  $sync = Wait-Synced $w
  if ($sync -eq 'pending') { return @('refused', "$rel (work copy not yet uploaded by OneDrive; try again)") }
  if ($sync -eq 'error') { return @('refused', "$rel (OneDrive reports a sync error on the work copy)") }
  if (Test-InUse $p) { return @('refused', "$rel (P file is open in an application)") }
  $null = Copy-Exact $p (Prev-Of $e.key $rel)
  Set-ReadOnly $p $false
  try { $h = Copy-Exact $w $p } finally { Set-ReadOnly $p $true }
  if ($h -ne $hw) { throw "$rel did not verify on P" }
  $f.p_sha256 = $h
  $e.published_at = Now
  $e.publish_count = [int]$e.publish_count + 1
  $e.last_activity = Now
  Write-Json $path $e
  $n = ''; if ($sync -ne 'synced') { $n = $sync }
  Log 'publish' $rel $h 'published' $n
  return @('published', "$rel $(Short $h)")
}

function My-Entries([string]$mode, $rels) {
  # Emits the caller's open entries of one mode, all of them or those named. Call it as @(My-Entries ...).
  $all = @(Open-Entries | Where-Object { $_.e.owner -eq $script:Me -and $_.e.mode -eq $mode })
  $rels = @($rels | Where-Object { "$_" -ne '' })
  if ($rels.Count -eq 0) { return $all }
  $out = @()
  foreach ($r in $rels) {
    $hit = @($all | Where-Object { $_.e.relative_path -ieq $r })
    if ($hit.Count -eq 0) { throw "REFUSED:you have no open Mode $mode entry for $r (if it expired, check it out again to resume)" }
    $out += $hit[0]
  }
  return $out
}

# ---------- verbs ----------

function Do-Checkout($rest) {
  $t = Targets $rest
  if ($t.Count -ne 1) { Say 'REFUSED' 'name exactly one file to check out'; return }
  $rel = $t[0]; $p = P-Of $rel; $w = W-Of $rel; $key = Key-Of $rel; $ep = Entry-Path $key
  $isNew = -not (Test-Path -LiteralPath $p -PathType Leaf)
  if ($isNew -and -not (Test-Path -LiteralPath $w -PathType Leaf)) { Say 'REFUSED' "no such file on P: $rel (for a new document, put it at work\$rel first)"; return }
  if ($isNew -and -not (Test-Path -LiteralPath (Split-Path -Parent $p))) { Say 'REFUSED' "the P folder for $rel does not exist; the script creates no folders on P"; return }
  if ((Mode-Of $rel) -ne 'A') { Say 'REFUSED' "$rel is Mode B in the mode table: use /mei-open"; return }
  $cc = Conflict-Copies $key
  if ($cc.Count) { Say 'REFUSED' "OneDrive conflict copy in the register for this file ($($cc -join ', ')); the engineers resolve it"; return }
  if (Test-Path -LiteralPath $ep) {
    $e = Read-Json $ep
    if ($e.owner -eq $script:Me) { $e.last_activity = Now; Write-Json $ep $e; Say 'OK' "already checked out by you since $($e.opened_at): edit work\$rel"; return }
    Say 'REFUSED' "held by $($e.owner) since $($e.opened_at) (Mode $($e.mode), idle $(Idle-Of $e) working days)"; return
  }
  $pp = Path-Problem $rel
  if ($pp) { Say 'REFUSED' $pp; return }
  $prevDir = Join-Path $script:Reg "prev\$key"
  if ($isNew) {
    $e = [ordered]@{ key = $key; mode = 'A'; relative_path = $rel; files = @([ordered]@{ relative_path = $rel; p_sha256_open = $null; p_sha256 = $null; bytes = $null }); owner = $script:Me; computer = $script:Pc; opened_at = (Now); last_activity = (Now); published_at = $null; publish_count = 0; closed_at = $null; state = 'open'; retired_at = $null; retired_by = $null; note = 'new file' }
    if (-not (New-ExclusiveJson $ep $e)) { Say 'REFUSED' 'another check-out of this path was registered at the same moment'; return }
    if (Test-Path -LiteralPath $prevDir) { Remove-Item -LiteralPath $prevDir -Recurse -Force }
    Log 'checkout' $rel '' 'registered new file' ''
    Say 'OK' "registered new file $rel; edit work\$rel; /mei-publish creates it on P once accepted$(Path-Note $rel)"; return
  }
  if ((Get-Item -LiteralPath $p -Force).IsReadOnly) { Say 'REFUSED' "$rel is read-only on P but not in the register: held outside MEI, or another check-out has not synced yet; ask document control"; return }
  if (Test-InUse $p) { Say 'REFUSED' "$rel is open in an application on P"; return }
  $hp = Hash-File $p
  $resume = $false
  if ((Test-Path -LiteralPath $w) -and (Hash-File $w) -ne $hp) {
    # The work copy holds unpublished work. Keep it only if it is this engineer's, left by an expired check-out, and P has not changed since.
    $ed = Join-Path $script:Reg 'expired'
    $last = $null
    if (Test-Path -LiteralPath $ed) { $last = @(Get-ChildItem -LiteralPath $ed -File -Filter "$($key)_*.json" | Sort-Object Name -Descending | Select-Object -First 1) }
    if ($last) { $x = Read-Json $last[0].FullName; if ($x.mode -eq 'A' -and $x.owner -eq $script:Me -and $x.files[0].p_sha256 -eq $hp) { $resume = $true } }
    if (-not $resume) { Say 'REFUSED' "work\$rel exists and differs from P; it may hold unpublished work from an earlier check-out. Compare it, move it out of work\, then check out again"; return }
  }
  Set-ReadOnly $p $true
  $note = $null; if ($resume) { $note = 'resumed after expiry; work copy kept' }
  $e = [ordered]@{ key = $key; mode = 'A'; relative_path = $rel; files = @([ordered]@{ relative_path = $rel; p_sha256_open = $hp; p_sha256 = $hp; bytes = (Get-Item -LiteralPath $p -Force).Length }); owner = $script:Me; computer = $script:Pc; opened_at = (Now); last_activity = (Now); published_at = $null; publish_count = 0; closed_at = $null; state = 'open'; retired_at = $null; retired_by = $null; note = $note }
  if (-not (New-ExclusiveJson $ep $e)) { Set-ReadOnly $p $false; Say 'REFUSED' 'another check-out of this file was registered at the same moment'; return }
  if (-not $resume) {
    try { $null = Copy-Exact $p $w }
    catch { Remove-Item -LiteralPath $ep -Force; Set-ReadOnly $p $false; throw }
  }
  if (Test-Path -LiteralPath $prevDir) { Remove-Item -LiteralPath $prevDir -Recurse -Force }
  if ($resume) {
    Log 'checkout' $rel $hp 'resumed' 'after expiry; work copy kept'
    Say 'OK' "resumed $rel after expiry ($(Short $hp)); your unpublished work in work\$rel is kept; P is read-only to others until check-in$(Path-Note $rel)"; return
  }
  Log 'checkout' $rel $hp 'checked out' ''
  Say 'OK' "checked out $rel ($(Short $hp)); edit work\$rel; P is read-only to others until check-in$(Path-Note $rel)"
}

function Do-Publish($rest) {
  $t = Targets $rest
  $list = @(My-Entries 'A' $t)
  if ($list.Count -eq 0) { Say 'OK' 'nothing checked out by you'; return }
  $pub = @(); $same = @(); $ref = @()
  foreach ($pe in $list) {
    $r = Publish-One $pe.path $pe.e
    switch ($r[0]) { 'published' { $pub += $r[1] } 'unchanged' { $same += $r[1] } default { $ref += $r[1] } }
  }
  $parts = @()
  if ($pub.Count) { $parts += "published $($pub.Count): $($pub -join '; ')" }
  if ($same.Count -and $t.Count) { $parts += "unchanged $($same.Count): $($same -join '; ')" } elseif ($same.Count) { $parts += "unchanged $($same.Count)" }
  if ($ref.Count) { $parts += "refused $($ref.Count): $($ref -join '; ')" }
  if ($ref.Count) { Say 'REFUSED' ($parts -join ' | ') } else { Say 'OK' ($parts -join ' | ') }
}

function Do-Reject($rest) {
  $t = Targets $rest
  if ($t.Count -ne 1) { Say 'REFUSED' 'name exactly one file'; return }
  $pe = @(My-Entries 'A' $t)[0]; $path = $pe.path; $e = $pe.e; $rel = $e.relative_path; $f = $e.files[0]
  $p = P-Of $rel; $w = W-Of $rel
  if ($null -eq $f.p_sha256) { Say 'REFUSED' "$rel is a new file not yet on P: change or remove work\$rel instead"; return }
  if (-not (Test-Path -LiteralPath $p)) { Say 'REFUSED' "$rel is missing on P; stop and tell the user"; return }
  $hp = Hash-File $p
  $dirty = (Test-Path -LiteralPath $w) -and (Hash-File $w) -ne $hp
  if ($dirty) {
    # The work copy is about to be overwritten: make sure OneDrive has its version first.
    $sync = Wait-Synced $w
    if ($sync -eq 'pending') { Say 'REFUSED' "work\$rel is not yet uploaded by OneDrive, so its version would be lost; try again"; return }
  }
  if ($hp -ne $f.p_sha256) {
    # P was changed outside this check-out. The engineer gives up their change and takes P as the new base.
    $old = $f.p_sha256
    $h = Copy-Exact $p $w
    Set-ReadOnly $p $true
    $f.p_sha256 = $h; $e.last_activity = Now; Write-Json $path $e
    $pd = Join-Path $script:Reg "prev\$($e.key)"; if (Test-Path -LiteralPath $pd) { Remove-Item -LiteralPath $pd -Recurse -Force }
    Log 'reject' $rel $h 'rebased on changed P' "fingerprint was $(Short $old)"
    Say 'OK' "P had been changed outside your check-out: your unpublished change is dropped and work\$rel now matches P ($(Short $h)); your version stays in SharePoint version history; keep working or check in"; return
  }
  if ($dirty) {
    $h = Copy-Exact $p $w
    $e.last_activity = Now; Write-Json $path $e
    Log 'reject' $rel $h 'work copy restored from P' ''
    Say 'OK' "unpublished change dropped: work\$rel restored from P ($(Short $h)); the rejected version stays in SharePoint version history"; return
  }
  $prev = Prev-Of $e.key $rel
  if (-not (Test-Path -LiteralPath $prev)) { Say 'REFUSED' 'nothing to reject: work copy equals P and no earlier published version is kept'; return }
  if (Test-InUse $p) { Say 'REFUSED' "$rel is open in an application on P"; return }
  Set-ReadOnly $p $false
  try { $h = Copy-Exact $prev $p } finally { Set-ReadOnly $p $true }
  $null = Copy-Exact $prev $w
  Remove-Item -LiteralPath $prev -Force
  $f.p_sha256 = $h; $e.last_activity = Now
  Write-Json $path $e
  Log 'reject' $rel $h 'last publish rolled back' ''
  Say 'OK' "last publish rejected: P and work\$rel restored to $(Short $h)"
}

function Do-Checkin($rest) {
  $t = Targets $rest
  $list = @(My-Entries 'A' $t)
  if ($list.Count -eq 0) { Say 'OK' 'nothing checked out by you'; return }
  $done = @(); $ref = @()
  foreach ($pe in $list) {
    $path = $pe.path; $e = $pe.e; $rel = $e.relative_path; $p = P-Of $rel
    $r = Publish-One $path $e
    if ($r[0] -eq 'refused') { $ref += $r[1]; continue }
    if ($r[0] -eq 'published') { $e = Read-Json $path }
    if ((Test-Path -LiteralPath $p) -and (Hash-File $p) -eq $e.files[0].p_sha256) { Set-ReadOnly $p $false }
    $e.closed_at = Now
    Retire-Entry $path $e 'closed' 'checked in' ''
    Log 'checkin' $rel $e.files[0].p_sha256 'checked in' ''
    if ($r[0] -eq 'published') { $done += "$rel (published first)" } else { $done += $rel }
  }
  $parts = @()
  if ($done.Count) { $parts += "checked in $($done.Count): $($done -join '; ')" }
  if ($ref.Count) { $parts += "refused $($ref.Count): $($ref -join '; ')"; Say 'REFUSED' ($parts -join ' | ') } else { Say 'OK' ($parts -join ' | ') }
}

function Do-Open($rest) {
  $t = Targets $rest
  if ($t.Count -lt 1) { Say 'REFUSED' 'name the file to open, then any xrefs'; return }
  $rel = $t[0]; $key = Key-Of $rel; $ep = Entry-Path $key
  foreach ($r in $t) { if (-not (Test-Path -LiteralPath (P-Of $r) -PathType Leaf)) { Say 'REFUSED' "no such file on P: $r"; return } }
  if ((Mode-Of $rel) -ne 'B') { Say 'REFUSED' "$rel is Mode A in the mode table: use /mei-checkout"; return }
  $cc = Conflict-Copies $key
  if ($cc.Count) { Say 'REFUSED' "OneDrive conflict copy in the register for this file ($($cc -join ', ')); the engineers resolve it"; return }
  if (Test-Path -LiteralPath $ep) {
    $e = Read-Json $ep
    if ($e.owner -eq $script:Me) { $e.last_activity = Now; Write-Json $ep $e; Say 'OK' "already open by you since $($e.opened_at)"; return }
    Say 'REFUSED' "held by $($e.owner) since $($e.opened_at) (Mode $($e.mode), idle $(Idle-Of $e) working days)"; return
  }
  foreach ($r in $t) { $pp = Path-Problem $r; if ($pp) { Say 'REFUSED' $pp; return } }
  $files = @(); foreach ($r in $t) { $h = Hash-File (P-Of $r); $files += , ([ordered]@{ relative_path = $r; p_sha256_open = $h; p_sha256 = $h; bytes = (Get-Item -LiteralPath (P-Of $r) -Force).Length }) }
  $e = [ordered]@{ key = $key; mode = 'B'; relative_path = $rel; files = $files; owner = $script:Me; computer = $script:Pc; opened_at = (Now); last_activity = (Now); published_at = $null; publish_count = 0; closed_at = $null; state = 'open'; retired_at = $null; retired_by = $null; note = $null }
  if (-not (New-ExclusiveJson $ep $e)) { Say 'REFUSED' 'another session on this file was registered at the same moment'; return }
  $sync = @()
  try { foreach ($f in $files) { $w = W-Of $f.relative_path; $null = Copy-Exact (P-Of $f.relative_path) $w; $sync += Wait-Synced $w } }
  catch { Remove-Item -LiteralPath $ep -Force; throw }
  Log 'open' $rel $files[0].p_sha256_open 'opened' "files $($files.Count)"
  $x = ''; if ($files.Count -gt 1) { $x = " with $($files.Count - 1) xref(s)" }
  $s = ''; if ($sync -contains 'pending') { $s = '; snapshot upload still pending' } elseif ($sync -contains 'unknown') { $s = '; sync not confirmed' }
  Say 'OK' "opened $rel$x ($(Short $files[0].p_sha256_open))$s; work on the P file in its own application; run /mei-close when done"
}

function Do-Close($rest) {
  $t = Targets $rest
  $list = @(My-Entries 'B' $t)
  if ($list.Count -eq 0) { Say 'OK' 'no Mode B session open by you'; return }
  $out = @()
  foreach ($pe in $list) {
    $r = Snapshot-Close $pe.path $pe.e 'closed' ''
    $c = 'unchanged'; if ($r[0] -gt 0) { $c = "$($r[0]) file(s) changed" }
    $out += "$($pe.e.relative_path) ($c; $($r[1]))"
  }
  Say 'OK' ("closed $($out.Count): " + ($out -join '; '))
}

function Do-Rollback($rest) {
  $t = Targets $rest
  if ($t.Count -ne 1) { Say 'REFUSED' 'name exactly one file'; return }
  $rel = $t[0]; $key = Key-Of $rel
  if (Test-Path -LiteralPath (Entry-Path $key)) { Say 'REFUSED' "$rel has an open session; close it first"; return }
  $cp = Join-Path $script:Reg "closed\$key.json"
  if (-not (Test-Path -LiteralPath $cp)) { Say 'REFUSED' "no closed Mode B session recorded for $rel"; return }
  $e = Read-Json $cp
  if ($e.mode -ne 'B') { Say 'REFUSED' "$rel was not a Mode B session; for Mode A use reject"; return }
  if ($e.rolled_back_at) { Say 'REFUSED' "already rolled back at $($e.rolled_back_at)"; return }
  $todo = @($e.files | Where-Object { $_.p_sha256 -ne $_.p_sha256_open })
  if ($todo.Count -eq 0) { Say 'OK' 'nothing to roll back: the session changed nothing'; return }
  foreach ($f in $todo) {
    $p = P-Of $f.relative_path
    if (-not (Test-Path -LiteralPath $p) -or (Hash-File $p) -ne $f.p_sha256) { Say 'REFUSED' "$($f.relative_path) changed on P since the session closed; stop and tell the user"; return }
    if (-not (Test-Path -LiteralPath (Prev-Of $key $f.relative_path))) { Say 'REFUSED' "opened snapshot of $($f.relative_path) not found"; return }
    if (Test-InUse $p) { Say 'REFUSED' "$($f.relative_path) is open in an application on P"; return }
    if ((Get-Item -LiteralPath $p -Force).IsReadOnly) { Say 'REFUSED' "$($f.relative_path) is read-only on P"; return }
  }
  foreach ($f in $todo) {
    $prev = Prev-Of $key $f.relative_path
    $h = Copy-Exact $prev (P-Of $f.relative_path)
    $null = Copy-Exact $prev (W-Of $f.relative_path)
    Log 'rollback' $f.relative_path $h 'rolled back' ''
  }
  $e.rolled_back_at = Now; $e.rolled_back_by = $script:Me
  Write-Json $cp $e
  Say 'OK' "rolled back $($todo.Count) file(s) of $rel to the opened snapshot"
}

function Do-Status($rest, $swept) {
  $auto = @()
  if (@($rest) -contains 'start') {
    foreach ($pe in @(Open-Entries | Where-Object { $_.e.owner -eq $script:Me -and $_.e.mode -eq 'B' })) {
      $r = Snapshot-Close $pe.path $pe.e 'expired' 'closed at the owner''s next session start'
      $auto += $pe.e.relative_path
      Log 'expire' $pe.e.relative_path '' 'closed at session start' ''
    }
  }
  $mine = @(); $others = @(); $stale = [int]$script:Settings['checkout_stale_days']; $exd = [int]$script:Settings['checkout_expiry_days']
  foreach ($pe in @(Open-Entries)) {
    $e = $pe.e
    $idle = Idle-Of $e
    $s = ''; if ($idle -ge $stale) { $s = ", stale: expires after $exd idle working days" }
    if ($e.owner -eq $script:Me) {
      $m = ''
      if ($e.mode -eq 'A') { $w = W-Of $e.relative_path; if ((Test-Path -LiteralPath $w) -and (Hash-File $w) -ne $e.files[0].p_sha256) { $m = ' modified' } }
      $mine += "$($e.mode) $($e.relative_path)$m (idle $idle$s)"
    } else { $others += "$($e.mode) $($e.relative_path) by $($e.owner) since $(([string]$e.opened_at).Substring(0, 10)) (idle $idle$s)" }
  }
  $exp = @()
  $ed = Join-Path $script:Reg 'expired'
  if (Test-Path -LiteralPath $ed) {
    foreach ($x in Get-ChildItem -LiteralPath $ed -File -Filter '*.json') {
      $e = Read-Json $x.FullName
      if ($e.owner -eq $script:Me -and -not $e.owner_told_at) { $exp += "$($e.relative_path) ($($e.note))"; $e.owner_told_at = Now; Write-Json $x.FullName $e }
    }
  }
  $cc = @()
  if (Test-Path -LiteralPath $script:Reg) { $cc = @(Get-ChildItem -LiteralPath $script:Reg -File -Filter '*.json' | Where-Object { $_.Name -notmatch '^[0-9a-f]{16}\.json$' } | ForEach-Object { $_.Name }) }
  $parts = @("open $($mine.Count + $others.Count)")
  if ($mine.Count) { $parts += "mine: $($mine -join '; ')" }
  if ($others.Count) { $parts += "others: $($others -join '; ')" }
  if ($auto.Count) { $parts += "closed at session start: $($auto -join '; ')" }
  if ($exp.Count) { $parts += "expired of mine: $($exp -join '; ')" }
  if (@($swept).Count) { $parts += "expired now: $($swept -join '; ')" }
  if ($cc.Count) { $parts += "conflict copies: $($cc -join '; ')" }
  Say 'OK' ($parts -join ' | ')
}

function Do-Release($rest) {
  $lib = Split-Path -Parent $script:Ws
  $rj = Join-Path $lib '_Claude\release\RELEASE.json'
  if (@($rest).Count -ge 1 -and "$($rest[0])") { $rj = "$($rest[0])" }
  if (-not (Test-Path -LiteralPath $rj)) { Say 'FAIL' "release file not found: $rj"; return }
  $rel = Read-Json $rj
  $meiRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
  $libRoot = $null
  $cands = @((Join-Path $meiRoot '..\mei-library'), (Join-Path $meiRoot ('..\..\mei-library\' + (Split-Path -Leaf $meiRoot))))
  foreach ($c in $cands) { if (Test-Path -LiteralPath (Join-Path $c '.claude-plugin\plugin.json')) { $libRoot = (Resolve-Path -LiteralPath $c).Path; break } }
  if (-not $libRoot) {
    $up = Join-Path $meiRoot '..\..\mei-library'
    if (Test-Path -LiteralPath $up) { $libRoot = @(Get-ChildItem -LiteralPath $up -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName '.claude-plugin\plugin.json') } | Sort-Object LastWriteTime -Descending | ForEach-Object { $_.FullName }) | Select-Object -First 1 }
  }
  $installed = @{}
  foreach ($pr in @(@('plugins/mei', $meiRoot), @('plugins/mei-library', $libRoot))) {
    if (-not $pr[1]) { continue }
    foreach ($x in Get-ChildItem -LiteralPath $pr[1] -Recurse -File -Force | Where-Object { $_.FullName -notmatch '\\\.git(\\|$)' }) {
      $installed[$pr[0] + '/' + ($x.FullName.Substring($pr[1].Length + 1) -replace '\\', '/')] = $x.FullName
    }
  }
  $changed = @(); $missing = @(); $extra = @(); $ok = 0
  foreach ($k in $rel.files.Keys) {
    if (-not $installed.ContainsKey($k)) { $missing += $k; continue }
    if ((Hash-Normalized $installed[$k]) -eq $rel.files[$k]) { $ok++ } else { $changed += $k }
  }
  foreach ($k in $installed.Keys) { if (-not $rel.files.Contains($k)) { $extra += $k } }
  $tmpl = Join-Path (Split-Path -Parent $rj) 'PROJECT-INSTRUCTIONS.md'
  $tnote = 'instructions not found'
  $tbad = $true
  if (Test-Path -LiteralPath $tmpl) {
    $lines = [IO.File]::ReadAllLines($tmpl, $script:Utf8)
    $a = [array]::IndexOf($lines, '## 1. Authority'); $b = [array]::IndexOf($lines, '===== END MEI PROJECT INSTRUCTIONS =====')
    $sv = ($lines | Where-Object { $_ -match '^- TEMPLATE_VERSION: (.+)$' } | Select-Object -First 1) -replace '^- TEMPLATE_VERSION: ', ''
    $ss = ($lines | Where-Object { $_ -match '^- TEMPLATE_SHA256: (.+)$' } | Select-Object -First 1) -replace '^- TEMPLATE_SHA256: ', ''
    if ($a -lt 0 -or $b -lt $a) { $tnote = 'instructions have no Authority or END line' }
    else {
      $th = Hash-Text (($lines[$a..$b]) -join "`n")
      if ($th -ne $ss.Trim()) { $tnote = "instructions text does not match their TEMPLATE_SHA256 ($(Short $th))" }
      elseif ($rel.template_sha256 -and $th -ne $rel.template_sha256) { $tnote = 'instructions differ from RELEASE.json template_sha256' }
      else { $tnote = "TEMPLATE_VERSION $($sv.Trim()), TEMPLATE_SHA256 $(Short $th)"; $tbad = $false }
    }
  }
  $head = "commit $(([string]$rel.commit).Substring(0, [Math]::Min(12, ([string]$rel.commit).Length))) released $($rel.released_at)"
  if (-not $libRoot) { $missing += 'mei-library plugin root not found' }
  if ($changed.Count + $missing.Count + $extra.Count -eq 0 -and -not $tbad) { Say 'OK' "$head; $ok plugin files match; $tnote"; return }
  $d = @()
  if ($changed.Count) { $d += "changed $($changed.Count) (first: $($changed[0]))" }
  if ($missing.Count) { $d += "missing $($missing.Count) (first: $($missing[0]))" }
  if ($extra.Count) { $d += "extra $($extra.Count) (first: $($extra[0]))" }
  Say 'FAIL' "$head; $ok match; $($d -join '; '); $tnote"
}

# ---------- main ----------

try {
  if ($args.Count -lt 1) { $script:Verb = 'mei-p'; Say 'REFUSED' 'no verb; use checkout, publish, reject, checkin, open, close, rollback, status, expire, log or release'; return }
  $script:Verb = "$($args[0])".ToLowerInvariant()
  $rest = @(); if ($args.Count -gt 1) { $rest = @($args[1..($args.Count - 1)]) }
  Read-Config
  Load-Project ($script:Verb -ne 'release')
  if ($script:Verb -eq 'release') { Do-Release $rest; return }
  $swept = Sweep
  switch ($script:Verb) {
    'checkout' { Do-Checkout $rest }
    'publish' { Do-Publish $rest }
    'reject' { Do-Reject $rest }
    'checkin' { Do-Checkin $rest }
    'open' { Do-Open $rest }
    'close' { Do-Close $rest }
    'rollback' { Do-Rollback $rest }
    'status' { Do-Status $rest $swept }
    'expire' { if (@($swept).Count) { Say 'OK' "expired $(@($swept).Count): $($swept -join '; ')" } else { Say 'OK' "nothing idle for $($script:Settings['checkout_expiry_days']) working days" } }
    'log' { $text = ($rest -join ' ').Trim(); if (-not $text) { Say 'REFUSED' 'no text' } else { Log 'note' '' '' 'note' $text; Say 'OK' 'noted' } }
    default { Say 'REFUSED' "unknown verb $($script:Verb)" }
  }
} catch {
  if (-not $script:Verb) { $script:Verb = 'mei-p' }
  $m = $_.Exception.Message
  if ($m.StartsWith('REFUSED:')) { Say 'REFUSED' $m.Substring(8) } else { Say 'ERROR' $m }
}
exit 0
# SIG # Begin signature block
# MIIFhgYJKoZIhvcNAQcCoIIFdzCCBXMCAQExDzANBglghkgBZQMEAgEFADB5Bgor
# BgEEAYI3AgEEoGswaTA0BgorBgEEAYI3AgEeMCYCAwEAAAQQH8w7YFlLCE63JNLG
# KX7zUQIBAAIBAAIBAAIBAAIBADAxMA0GCWCGSAFlAwQCAQUABCAojlTRiCvCqlHN
# 5XN274s7CE33QxKiM2Z8RT340oYNlqCCAvowggL2MIIB3qADAgECAhBHzfLk7oKO
# v0saYKKElfhtMA0GCSqGSIb3DQEBCwUAMBwxGjAYBgNVBAMTEU1icm9oIEVuZ2lu
# ZWVyaW5nMB4XDTI2MDcwMTE0NDQwNloXDTI3MDcwMTIwNDQwNlowHDEaMBgGA1UE
# AxMRTWJyb2ggRW5naW5lZXJpbmcwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEK
# AoIBAQC9ZuaRhQsbS1vVvrCN8se0EE18kS+kk0BZneFdwO2i0+CEi/bAB2pGICSx
# ht3R/zeR7IICTUgGUqE0YL1xlXaHscQJ7ew+Vb40ZABMO3uXe2XNV0HlyhaZI9wV
# oJx4iCKM0RhQPlT8YW8lJmCN8qzNtFCeVT7BF1zlJyTmHWDcsp1UBcDrM7zU/Iyi
# C+rconSdeHQ4xSWYPMIVXq0P87bj26XUqPeDFuyjQ+uP2AlNR35OlLFeYrBzSjik
# u/e71pLgmd+SDn+M4rIhB2+CHUqxUMthRqONhfiI9S+ov9LjLrC6vzet+H6tCSm0
# pbVQd87W7hO7bmq67fSCkG+O7y5hAgMBAAGjNDAyMAwGA1UdEwEB/wQCMAAwIgYD
# VR0lAQH/BBgwFgYIKwYBBQUHAwMGCisGAQQBgjdUAwEwDQYJKoZIhvcNAQELBQAD
# ggEBADlgH0rjobwVX3HueQq6jwh1C/sN3N6UPVDJoYOan3I5NHuE9cQ7vOfaJEeV
# xQOW6BmJvGWtmuu95koQirPMYSadB6C99fsxwRqzopQ3DKAnb8I7OJbeKNyA96pC
# 0tgqm8khdo5KhmmLZmHqHQkmfp1Ecn9xRxSnwrMJw8NQKJMB/ugtBX2zAWV7h+Bx
# nYw7B4+6B0ijIDcxG0BjcO4rpTGY+h59ByuHPC/pzYd+s09zNpLiv1I4PHRpteKO
# s1+EaZF+bYPm7GnnyLiFtCvRP+pISa+KQpOvDWvBcXTNNBlLEXaqBTpGLB3YOO/S
# bkXyj8W3w9Q6YEJlLLENvFOuHLExggHiMIIB3gIBATAwMBwxGjAYBgNVBAMTEU1i
# cm9oIEVuZ2luZWVyaW5nAhBHzfLk7oKOv0saYKKElfhtMA0GCWCGSAFlAwQCAQUA
# oIGEMBgGCisGAQQBgjcCAQwxCjAIoAKAAKECgAAwGQYJKoZIhvcNAQkDMQwGCisG
# AQQBgjcCAQQwHAYKKwYBBAGCNwIBCzEOMAwGCisGAQQBgjcCARUwLwYJKoZIhvcN
# AQkEMSIEINQFMiy/TLEO9yttDPGyHAM+WyWF9vvVVykh0RGyLgGbMA0GCSqGSIb3
# DQEBAQUABIIBAGu2y6tPT7uZ+wlUpPrRd5iZdiBaON2/PVuMFWp1R/0sdeL3muAZ
# /QYywOgmKSDtoUDQgxP0aVowI+kPYpYk5pF1pgkwWPJERm1C9YjPKpJ/y65GVYzs
# ttM8vnaB3DhG5TBA/k1AwWO6WaD+mQ4OwdEDPAr1O91g7+lCOuDaiYsZMo9Rdiao
# HJfCNMiyBMlmTWEd60cAM4Tw25hCl/RCpSdjJeApMTieV/y5HeSG6PEethUh5d25
# 43aF1IvJ87O6km7VZoB9ePouWVdS3tthgjKmcDaOsXgsJ8L8BlsoXXdDNMPySE5V
# FITLTrw0mh5UOXpafhSQwywAJMx70L3w1CM=
# SIG # End signature block
