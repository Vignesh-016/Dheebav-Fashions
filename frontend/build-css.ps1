param([string]$TailwindCli = "$PSScriptRoot\tools\tailwindcss.exe")
if (-not (Test-Path -LiteralPath $TailwindCli)) {
  throw "Standalone Tailwind CLI not found at $TailwindCli. Place the approved Tailwind CLI binary at frontend/tools/tailwindcss.exe or pass -TailwindCli."
}
& $TailwindCli -i "$PSScriptRoot\assets\css\tailwind-input.css" -o "$PSScriptRoot\assets\css\tailwind.css" --minify
if ($LASTEXITCODE -ne 0) { throw "Tailwind CSS build failed with exit code $LASTEXITCODE." }
