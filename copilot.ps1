# Copilot CLI with read-only search and test commands pre-approved, so it searches
# without asking each time. Load it from your PowerShell profile (notepad $PROFILE):
#   . C:\path\to\alper-skills\copilot.ps1
# Then `copilot` works as before, with these flags added; extra arguments pass through.

function copilot {
    $exe = Get-Command copilot -CommandType Application | Select-Object -First 1
    & $exe `
        --allow-tool 'shell(rg)' `
        --allow-tool 'shell(codegraph)' `
        --allow-tool 'shell(git status)' `
        --allow-tool 'shell(git diff)' `
        --allow-tool 'shell(git log)' `
        --allow-tool 'shell(git show)' `
        --allow-tool 'shell(pytest)' `
        --allow-tool 'shell(ls)' `
        --allow-tool 'shell(cat)' `
        --allow-tool 'shell(Get-Content)' `
        --allow-tool 'shell(Get-ChildItem)' `
        --allow-tool 'shell(Select-String)' `
        --deny-tool 'shell(rm)' `
        --deny-tool 'shell(Remove-Item)' `
        --no-remote `
        @args
}
