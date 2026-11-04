# Revisa si tu Windows está listo para la capacitación. Solo mira: no instala ni cambia nada.
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$env:Path = "$env:USERPROFILE\.local\bin;$env:Path"
$faltan = 0
function Bien($t) { Write-Host "  [OK] $t" -ForegroundColor Green }
function Mal($t, $como) {
    Write-Host "  [FALTA] $t" -ForegroundColor Red
    Write-Host "     -> $como"
    $script:faltan++
}

Write-Host "`nRevisando tu Windows...`n"

$so = [System.Environment]::OSVersion.Version
if ($so.Build -ge 17763) { Bien "Windows, compilacion $($so.Build)" } else { Mal "Windows, compilacion $($so.Build)" "Actualiza a Windows 10 version 1809 o mas nuevo." }

$ram = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
if ($ram -ge 4) { Bien "Memoria: $ram GB" } else { Mal "Memoria: $ram GB" "Se necesitan 4 GB. Avisa al grupo." }

$libre = [math]::Floor((Get-PSDrive C).Free / 1GB)
if ($libre -ge 30) { Bien "Espacio libre: $libre GB" } else { Mal "Espacio libre: $libre GB" "Libera hasta tener 30 GB." }

if (Get-StartApps | Where-Object { $_.Name -eq 'Claude' }) {
    Bien "App de Claude instalada"
} else {
    Mal "Falta la app de Claude" "Descargala de https://claude.com/download"
}

if (Get-Command claude -ErrorAction SilentlyContinue) {
    Bien "Claude Code: $(claude --version)"
} else {
    Mal "Falta Claude Code" "Instalalo: irm https://claude.ai/install.ps1 | iex"
}

Write-Host ""
if ($faltan -eq 0) {
    Write-Host "Tu laptop esta lista. Envia una captura de esta pantalla al grupo." -ForegroundColor Green
} else {
    Write-Host "Te falta resolver: $faltan. Corrigelo y vuelve a pegar el comando." -ForegroundColor Yellow
}
Write-Host ""
