# Release

How a commit of this repository becomes the approved MEI release: RELEASE.json and the stamped project instructions are written to `_Claude\release` on SharePoint. Every session's preflight compares the engineer's installed plugins and pasted instructions with them (`mei-start`, `mei-config`). This page is for the release publisher, a person with edit rights on `_Claude\release`. Repository maintainers, human or AI, never publish.

## What a release is

| Part | Where | Made by |
|---|---|---|
| The commit | The default branch of the GitHub repository; organization sync delivers it to every account | The user, who commits and pushes by hand |
| `RELEASE.json` | `<lib>\_Claude\release\` | The release publisher, with the steps below |
| `PROJECT-INSTRUCTIONS.md` | `<lib>\_Claude\release\` | The release publisher: `templates/PROJECT-INSTRUCTIONS.md` at that commit, with TEMPLATE_VERSION and TEMPLATE_SHA256 filled in |

RELEASE.json holds:

| Field | Value |
|---|---|
| `commit` | The full commit ID released |
| `released_at`, `released_by` | Time with offset; the publisher's user name |
| `template_version` | See Stamps |
| `template_sha256` | See Stamps |
| `files` | One entry per file under `plugins/` at that commit: the path from the repository root with `/` separators, and the SHA-256 of the file with CRLF read as LF for text files (.md, .json, .csv, .ps1, .txt, .yml, .yaml) |

## Stamps

- **TEMPLATE_SHA256** is the SHA-256 of the UTF-8 text of the template from the line `## 1. Authority` through the line `===== END MEI PROJECT INSTRUCTIONS =====`, both included, lines joined with a single LF and no newline after the last line. The PROJECT block, where the stamps sit, is outside it.
- **TEMPLATE_VERSION** changes only when that text changes, so engineers repaste only when they must. If TEMPLATE_SHA256 equals the one in the RELEASE.json now published, keep its TEMPLATE_VERSION. Otherwise it is the release date and the first seven characters of the commit: `2026-12-02-ffd29c2`.
- The pasted text, from the line after BEGIN to the line before END, stamped, must stay under 12,000 characters (the product limit is 16,000).

## Timing

Organization sync reads the default branch. Two ways to line the push up with the release; the firm chooses one (OPEN-ITEMS):

1. **Sync automatically on.** A push reaches every account at once. From then until the publisher publishes that commit, every preflight reports a release FAIL. Publish straight after the push.
2. **Sync automatically off.** The Owner presses Sync in Plugins & skills right after the publisher publishes. Accounts change only at a release.

## Before releasing

1. The user has pushed the commit, and the maintainer reported the repository gates (bootstrap section 9) passing on exactly that commit.
2. Nothing in the commit is marked in OPEN-ITEMS as not to be released.
3. `plugins/mei/scripts/mei-p.ps1` in the commit is signed by the firm's code-signing certificate, the one IT put on the Cylance safe list (OPEN-ITEMS, OI-75). Any edit breaks the signature, so after the last change to the script and before the commit, the person holding the certificate's private key signs it in their own PowerShell and checks the result is `Valid`:

   ```powershell
   $repo = 'C:\path\to\MEI_Project_Manager'
   $cert = Get-ChildItem Cert:\CurrentUser\My -CodeSigningCert | Where-Object Subject -eq 'CN=Mbroh Engineering'
   Set-AuthenticodeSignature -FilePath "$repo\plugins\mei\scripts\mei-p.ps1" -Certificate $cert -HashAlgorithm SHA256 -TimestampServer 'http://timestamp.digicert.com'
   (Get-AuthenticodeSignature "$repo\plugins\mei\scripts\mei-p.ps1").Status
   ```

   `.gitattributes` (`*.ps1 -text`) keeps Git from changing the signed bytes. The timestamp keeps the signature valid after the certificate expires. When the certificate is renewed, IT adds the new one to the safe list before the release.

## Steps

Inline commands in Windows PowerShell 5.1, one block at a time, on the publisher's computer. Nothing is saved as a script. Set the three paths first; they persist only within one PowerShell window, so run every block in the same window.

1. Paths:

   ```powershell
   $repo = 'C:\path\to\MEI_Project_Manager'
   $lib  = 'C:\path\to\the synced Projects library'
   $out  = Join-Path $env:TEMP 'mei_release'
   ```

2. Export the commit with LF line endings:

   ```powershell
   git -C $repo fetch origin
   $commit = (git -C $repo rev-parse origin/main).Trim()
   Remove-Item -LiteralPath $out -Recurse -Force -ErrorAction SilentlyContinue; $null = New-Item -ItemType Directory -Path $out
   git -C $repo -c core.autocrlf=false archive --format=zip -o "$out\src.zip" $commit plugins templates
   Expand-Archive -LiteralPath "$out\src.zip" -DestinationPath "$out\src"
   "commit $commit"
   ```

3. Hash every plugin file:

   ```powershell
   $u = New-Object System.Text.UTF8Encoding($false); $sha = [Security.Cryptography.SHA256]::Create()
   $root = "$out\src\plugins"; $files = [ordered]@{}
   Get-ChildItem -LiteralPath $root -Recurse -File -Force | Sort-Object FullName | ForEach-Object {
     $b = [IO.File]::ReadAllBytes($_.FullName)
     if ($_.Extension -in '.md','.json','.csv','.ps1','.txt','.yml','.yaml') { $b = $u.GetBytes(($u.GetString($b) -replace "`r`n", "`n")) }
     $files['plugins/' + $_.FullName.Substring($root.Length + 1).Replace('\', '/')] = -join ($sha.ComputeHash($b) | ForEach-Object { $_.ToString('x2') })
   }
   "plugin files $($files.Count)"
   ```

4. Stamp the instructions:

   ```powershell
   $lines = [IO.File]::ReadAllLines("$out\src\templates\PROJECT-INSTRUCTIONS.md", $u)
   $s = [array]::IndexOf($lines, '===== BEGIN MEI PROJECT INSTRUCTIONS ====='); $a = [array]::IndexOf($lines, '## 1. Authority'); $z = [array]::IndexOf($lines, '===== END MEI PROJECT INSTRUCTIONS =====')
   if ($s -lt 0 -or $a -lt $s -or $z -lt $a) { throw 'template markers missing' }
   $tsha = -join ($sha.ComputeHash($u.GetBytes(($lines[$a..$z]) -join "`n")) | ForEach-Object { $_.ToString('x2') })
   $tver = (Get-Date -Format 'yyyy-MM-dd') + '-' + $commit.Substring(0, 7)
   $old = Join-Path $lib '_Claude\release\RELEASE.json'
   if (Test-Path -LiteralPath $old) { $prev = [IO.File]::ReadAllText($old, $u) | ConvertFrom-Json; if ($prev.template_sha256 -eq $tsha) { $tver = $prev.template_version } }
   $stamped = @($lines | ForEach-Object { if ($_ -like '- TEMPLATE_VERSION:*') { "- TEMPLATE_VERSION: $tver" } elseif ($_ -like '- TEMPLATE_SHA256:*') { "- TEMPLATE_SHA256: $tsha" } else { $_ } })
   $pasted = (($stamped[($s + 1)..($z - 1)]) -join "`n").Length
   if ($pasted -ge 12000) { throw "pasted text is $pasted characters; the limit is 12,000" }
   [IO.File]::WriteAllText("$out\PROJECT-INSTRUCTIONS.md", ($stamped -join "`n") + "`n", $u)
   "TEMPLATE_VERSION $tver; TEMPLATE_SHA256 $tsha; pasted characters $pasted"
   ```

5. Write RELEASE.json:

   ```powershell
   $rel = [ordered]@{ commit = $commit; released_at = (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz'); released_by = $env:USERNAME; template_version = $tver; template_sha256 = $tsha; files = $files }
   [IO.File]::WriteAllText("$out\RELEASE.json", ($rel | ConvertTo-Json -Depth 4), $u)
   ([IO.File]::ReadAllText("$out\RELEASE.json", $u) | ConvertFrom-Json).files.PSObject.Properties.Name.Count
   ```

   The last line must print the same count as step 3.

6. Publish: copy `$out\RELEASE.json` and `$out\PROJECT-INSTRUCTIONS.md` into `<lib>\_Claude\release\`, replacing the files there, and wait until OneDrive shows them synced. SharePoint's version history keeps the previous release.

   ```powershell
   Copy-Item -LiteralPath "$out\RELEASE.json", "$out\PROJECT-INSTRUCTIONS.md" -Destination (Join-Path $lib '_Claude\release') -Force
   ```

7. Verify: in a local thread in any project workspace, or in PowerShell in that folder, run the release check (`mei-config`). It must print `release OK` with the new commit. Then remove `$out`.

8. If TEMPLATE_VERSION changed, tell the engineers: their next preflight reports it, and each repastes the published text with their own PROJECT block.

## Going back

Restore both files from their SharePoint version history to the previous release. The plugins on accounts follow the repository, so a release that must be withdrawn also needs the commit reverted and pushed by the user; until then preflight reports a release FAIL, which is the intended warning.
