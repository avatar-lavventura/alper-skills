# Install post-merge and post-checkout git hooks that run `codegraph sync` after a
# pull or branch switch, in every repo under a folder that has a .codegraph index.
# Usage, once per computer (and again after cloning a new repo):
#   .\scripts\install-codegraph-hooks.ps1 C:\path\to\odea

param([Parameter(Mandatory)][string]$Root)

# Git for Windows runs hooks with its own sh; the file needs LF line endings and no BOM.
$hook = "#!/bin/sh`ncodegraph sync >/dev/null 2>&1 &`n"

foreach ($repo in Get-ChildItem $Root -Directory) {
    if (-not (Test-Path (Join-Path $repo.FullName '.git'))) { continue }
    if (-not (Test-Path (Join-Path $repo.FullName '.codegraph'))) { continue }
    foreach ($name in 'post-merge', 'post-checkout') {
        $path = Join-Path $repo.FullName ".git\hooks\$name"
        if ((Test-Path $path) -and -not (Select-String -Quiet -Pattern 'codegraph sync' -Path $path)) {
            Write-Warning "$path already exists with other content, skipped"
            continue
        }
        [IO.File]::WriteAllText($path, $hook)
        Write-Host "installed $path"
    }
}
