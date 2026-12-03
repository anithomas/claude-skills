# One command for the whole video stack on Windows 10/11. Safe to rerun.
#   powershell -ExecutionPolicy Bypass -File setup-windows.ps1            install everything
#   powershell -ExecutionPolicy Bypass -File setup-windows.ps1 -Check     only report
#   ... -NoLatex   skip MiKTeX (MathTex will not work)
param([switch]$Check, [switch]$NoLatex)
$ErrorActionPreference = 'Continue'
function Has($c) { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
function RefreshPath {
  $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User') + ";$HOME\.local\bin"
}
function Install-Pkg($id) { winget.exe install --id $id -e --silent --accept-package-agreements --accept-source-agreements }
function FfmpegMajor { try { ((ffmpeg -version 2>$null | Select-Object -First 1) -replace '^ffmpeg version [^0-9]*(\d+).*','$1') -as [int] } catch { 0 } }
function Ok($m)  { Write-Host "  [ok]  $m" -ForegroundColor Green }
function Bad($m) { Write-Host "  [!!]  $m" -ForegroundColor Yellow; $script:fail = $true }
$script:fail = $false
$opt = "$HOME\.local\opt"; $bin = "$HOME\.local\bin"
New-Item -ItemType Directory -Force $opt, $bin | Out-Null
RefreshPath

if (-not $Check) {
  if (-not (Has winget)) { Write-Host "winget not found: update 'App Installer' from the Microsoft Store, then rerun."; exit 1 }
  Write-Host "== system tools (winget)"
  if (-not (Has git))    { Install-Pkg 'Git.Git' }
  if (-not (Has node))   { Install-Pkg 'OpenJS.NodeJS.LTS' }
  if (-not (Has uv))     { Install-Pkg 'astral-sh.uv' }
  if ((FfmpegMajor) -lt 7) { Install-Pkg 'Gyan.FFmpeg' }
  if (-not (Has blender)) { Install-Pkg 'BlenderFoundation.Blender' }
  if (-not $NoLatex -and -not (Has latex)) { Install-Pkg 'MiKTeX.MiKTeX' }
  RefreshPath

  Write-Host "== Python tools (uv)"
  foreach ($p in @(@{n='manim'; pkgs=@('manim')}, @{n='librosa'; pkgs=@('librosa','soundfile')})) {
    $venv = "$opt\$($p.n)\venv"
    if (-not (Test-Path "$venv\Scripts\python.exe")) { uv venv --python 3.12 $venv }
    uv pip install --python "$venv\Scripts\python.exe" @($p.pkgs)
  }
  Set-Content "$bin\manim.cmd" "@echo off`r`n`"$opt\manim\venv\Scripts\manim.exe`" %*"
  $up = [Environment]::GetEnvironmentVariable('Path','User')
  if ($up -notlike "*$bin*") { [Environment]::SetEnvironmentVariable('Path', "$up;$bin", 'User') }

  Write-Host "== video-shotcraft"
  $vs = "$HOME\video-shotcraft"; $pin = '4f1fa2d735fae349f40500d9b77d4d478cc56609'
  if (-not (Test-Path "$vs\.git")) { git init -q $vs; git -C $vs remote add origin https://github.com/Vincentwei1021/video-shotcraft.git }
  git -C $vs fetch -q --depth 1 origin $pin; git -C $vs checkout -q -f FETCH_HEAD
  Push-Location $vs; npm ci --no-audit --no-fund --loglevel=error; Set-Location template; npm ci --no-audit --no-fund --loglevel=error; Pop-Location

  Write-Host "== Blender MCP (telemetry off)"
  uvx mcp-for-blender install-addon
  if (Has claude) {
    if (-not ((claude mcp list 2>$null) -match '^blender')) { claude mcp add --scope user blender -e DISABLE_TELEMETRY=true -- uvx mcp-for-blender }
  } else { Write-Host "  claude CLI not found: after installing Claude Code run: claude mcp add --scope user blender -e DISABLE_TELEMETRY=true -- uvx mcp-for-blender" }
  RefreshPath
}

Write-Host "== check"
if ((FfmpegMajor) -ge 7) { Ok "ffmpeg $(FfmpegMajor)" } else { Bad "ffmpeg 7+ (open a NEW terminal and rerun -Check)" }
if (Has node) { Ok "node $(node -v)" } else { Bad "node" }
if (Has latex) { Ok "latex" } else { Bad "latex (MiKTeX; only needed for MathTex; may need a new terminal)" }
if (Test-Path "$opt\manim\venv\Scripts\manim.exe") { Ok "manim" } else { Bad "manim" }
if (Test-Path "$opt\librosa\venv\Scripts\python.exe") { Ok "librosa" } else { Bad "librosa" }
if (Test-Path "$HOME\video-shotcraft\template\node_modules") { Ok "video-shotcraft" } else { Bad "video-shotcraft" }
if (Has uvx) { Ok "uvx" } else { Bad "uv" }
if (Has blender) { Ok "blender on PATH" } else { Write-Host "  [-]  blender not on PATH (fine if installed; the addon step needs it opened once)" }
if (Has claude) { if ((claude mcp list 2>$null) -match '^blender') { Ok "claude mcp: blender" } else { Bad "claude mcp: blender not registered" } }
Write-Host ""
if ($script:fail) { Write-Host "Some checks failed. Open a NEW terminal and rerun with -Check; see TOMORROW.md." } else { Write-Host "All good." }
Write-Host "Manual: Blender > Edit > Preferences > Add-ons > enable 'Interface: MCP for Blender', then sidebar (N) > MCP for Blender > Connect. Restart Claude Code."
