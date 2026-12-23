# DISABLED 2026-12-23 at user request: no scans, no emails. Delete the next line to re-enable.
exit 0

$ErrorActionPreference = 'Stop'

$repoDir = 'C:\Users\quack\documents\projects\jobsearching'
$claudeCli = 'C:\Users\quack\AppData\Roaming\npm\claude.ps1'
$promptFile = Join-Path $repoDir 'scripts\cron_prompt.txt'
$logFile = Join-Path $repoDir 'scripts\cron_run.log'

Set-Location $repoDir

$prompt = Get-Content -Raw -Path $promptFile

$timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
"[$timestamp] starting scan run" | Out-File -FilePath $logFile -Append -Encoding utf8

$allowedTools = @(
    'Bash(node scripts/intern_scan.mjs)',
    'Bash(git add -A)',
    'Bash(git add:*)',
    'Bash(git commit:*)',
    'Bash(git push origin main)',
    'Bash(git log:*)',
    'Bash(node -e:*)',
    'Edit',
    'Write',
    'Read',
    'Glob',
    'Grep',
    'mcp__claude_ai_Gmail__send_message'
) -join ' '

try {
    $prompt | & $claudeCli -p --permission-mode acceptEdits --permission-prompts none --allowedTools $allowedTools --model sonnet 2>&1 |
        Out-File -FilePath $logFile -Append -Encoding utf8
    $exitCode = $LASTEXITCODE
    "[$timestamp] finished with exit code $exitCode" | Out-File -FilePath $logFile -Append -Encoding utf8
} catch {
    "[$timestamp] ERROR: $_" | Out-File -FilePath $logFile -Append -Encoding utf8
}
