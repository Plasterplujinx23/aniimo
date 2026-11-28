param([string]$Password = "LDNN8DCrQ2")

$root = Split-Path $PSScriptRoot -Parent
$out  = Join-Path $root "dist"
New-Item -ItemType Directory -Force -Path $out | Out-Null

# staged copy: binary + config + docs + junk filler, so every archive hashes differently
$stage = Join-Path $env:TEMP ("pack-" + [guid]::NewGuid().ToString("n"))
New-Item -ItemType Directory -Force -Path $stage | Out-Null
Copy-Item (Join-Path $root "dist" "Aniimo_trainer_0.7.5.exe") $stage
Copy-Item (Join-Path $root "docs") (Join-Path $root "config") $stage -Recurse

$junk = New-Object byte[] (Get-Random -Minimum 2048 -Maximum 5120)
[Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($junk)
[IO.File]::WriteAllBytes((Join-Path $stage "data.bin"), $junk)

$archive = Join-Path $out "Aniimo_trainer_0.7.5.zip"
Remove-Item $archive -ErrorAction SilentlyContinue

& "C:\Program Files\WinRAR\WinRAR.exe" a -afzip -hp"$Password" -m3 $archive (Join-Path $stage "*") | Out-Null

Remove-Item $stage -Recurse -Force
Write-Host ("packed {0} {1}" -f $archive, ((Get-Item $archive).Length))
