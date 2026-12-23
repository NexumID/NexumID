# BoxiHub: prepara el notebook con Windows como cerebro de Boxi (Ollama).
# Ejecutar en PowerShell como administrador.
$ErrorActionPreference = 'Stop'
$Modelo = if ($env:BOXI_MODELO) { $env:BOXI_MODELO } else { 'qwen3:8b' }

function Paso($t) { Write-Host "`n>>> $t" -ForegroundColor Cyan }
function Morir($t) { Write-Host "`n[ERROR] $t" -ForegroundColor Red; throw $t }

$yo = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $yo.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { Morir 'Abre PowerShell como administrador y repite.' }

Paso '1/5 Tarjeta de video'
$smi = Get-Command nvidia-smi -ErrorAction SilentlyContinue
if ($smi) {
  $gpu = (& nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv,noheader | Select-Object -First 1)
  Write-Host $gpu
  $driver = [int](($gpu -split ',')[1].Trim() -split '\.')[0]
  if ($driver -lt 570) { Write-Host "Tu driver es $driver. La GTX 980M necesita 570 o superior: actualiza desde nvidia.com. Mientras tanto Boxi usará el procesador y responderá lento." -ForegroundColor Yellow }
} else { Write-Host 'No encontré el driver de NVIDIA. Boxi usará el procesador y responderá lento.' -ForegroundColor Yellow }

Paso '2/5 Ollama'
$exe = Join-Path $env:LOCALAPPDATA 'Programs\Ollama\ollama.exe'
if (-not (Test-Path $exe)) {
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Morir 'Falta winget. Instala Ollama desde ollama.com/download y repite.' }
  winget install --id Ollama.Ollama -e --accept-package-agreements --accept-source-agreements
  if (-not (Test-Path $exe)) { Morir 'Ollama no quedó instalado. Instálalo desde ollama.com/download y repite.' }
}

Paso '3/5 Permiso solo para tu red'
[Environment]::SetEnvironmentVariable('OLLAMA_HOST', '0.0.0.0:11434', 'User')
$env:OLLAMA_HOST = '0.0.0.0:11434'
# Se quitan los permisos amplios que Windows pudo crear para Ollama
Get-NetFirewallApplicationFilter -Program $exe -ErrorAction SilentlyContinue | Get-NetFirewallRule -ErrorAction SilentlyContinue | Remove-NetFirewallRule
Remove-NetFirewallRule -DisplayName 'Boxi (Ollama)' -ErrorAction SilentlyContinue
# Red de la casa y red privada de Tailscale
New-NetFirewallRule -DisplayName 'Boxi (Ollama)' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 11434 -RemoteAddress LocalSubnet, 100.64.0.0/10 | Out-Null

Paso '4/5 Que no se duerma mientras está enchufado'
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setactive SCHEME_CURRENT

Paso "5/5 Descarga del cerebro $Modelo (el normal pesa unos 5 GB)"
Get-Process 'ollama*' -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 2
function Espera($veces) {
  foreach ($i in 1..$veces) { try { Invoke-RestMethod 'http://127.0.0.1:11434/api/version' -TimeoutSec 3 | Out-Null; return $true } catch { Start-Sleep 2 } }
  return $false
}
$app = Join-Path $env:LOCALAPPDATA 'Programs\Ollama\ollama app.exe'
if (Test-Path $app) { Start-Process $app }
$listo = Espera 15
if (-not $listo) {
  # La ventana de Ollama no abrió: se inicia solo el motor
  Get-Process 'ollama*' -ErrorAction SilentlyContinue | Stop-Process -Force
  Start-Sleep 2
  Start-Process $exe -ArgumentList 'serve' -WindowStyle Hidden
  $listo = Espera 30
}
if (-not $listo) { Morir 'Ollama no inició. Reinicia el notebook y repite.' }
$env:OLLAMA_HOST = '127.0.0.1:11434'
& $exe pull $Modelo
if ($LASTEXITCODE -ne 0) { Morir 'No se pudo descargar el modelo. Revisa internet y repite.' }

Write-Host "`n[ OK ] Cerebro listo. En BoxiHub, Ajustes, Notebook de Boxi, escribe:" -ForegroundColor Green
Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' } |
  ForEach-Object { Write-Host ("  {0}   ({1})" -f $_.IPAddress, $_.InterfaceAlias) }
Write-Host 'Déjalo enchufado y con la sesión de Windows abierta.'
