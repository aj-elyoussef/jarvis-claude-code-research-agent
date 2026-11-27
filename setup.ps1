# J.A.R.V.I.S. Claude Code Research Agent - Windows Setup Script

Write-Host "Initializing J.A.R.V.I.S. Medical & TCM Research Workspace..." -ForegroundColor Cyan

# Ensure required directories exist
$directories = @("library", "output", ".claude\skills")
foreach ($dir in $directories) {
    if (-not (Test-Path -Path $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
        Write-Host "[CREATED] $dir" -ForegroundColor Green
    } else {
        Write-Host "[EXISTS]  $dir" -ForegroundColor Yellow
    }
}

# Verify Node.js and npm
if (Get-Command node -ErrorAction SilentlyContinue) {
    $nodeVersion = node -v
    Write-Host "[OK] Node.js detected ($nodeVersion)" -ForegroundColor Green
} else {
    Write-Host "[WARNING] Node.js not found. Install Node.js LTS to run MCP servers." -ForegroundColor Red
}

# Verify Claude Code CLI
if (Get-Command claude -ErrorAction SilentlyContinue) {
    Write-Host "[OK] Claude Code CLI detected." -ForegroundColor Green
} else {
    Write-Host "[INFO] Claude Code CLI not detected. Install via: npm install -g @anthropic-ai/claude-code" -ForegroundColor Yellow
}

Write-Host "`nSetup complete! Place reference PDFs in '.\library\' and run 'claude' to launch J.A.R.V.I.S." -ForegroundColor Cyan
