# DREXX CRACKLAB - Read-only Windows hardware report
# Reads system information and writes a local text file only.
# It does not change settings, install software, upload data, or inspect game files.

$ErrorActionPreference = 'SilentlyContinue'
$timestamp = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
$outputPath = Join-Path $PSScriptRoot "hardware-report_$timestamp.txt"
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpus = Get-CimInstance Win32_VideoController
$ramBytes = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
$ramGB = if ($ramBytes) { [math]::Round($ramBytes / 1GB, 1) } else { 'Desconhecido' }

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('DREXX CRACKLAB - RELATORIO DE HARDWARE')
$lines.Add("Gerado em: $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')")
$lines.Add('')
$lines.Add('=== WINDOWS ===')
$lines.Add("Sistema: $($os.Caption)")
$lines.Add("Versao: $($os.Version)")
$lines.Add("Build: $($os.BuildNumber)")
$lines.Add("Arquitetura: $($os.OSArchitecture)")
$lines.Add('')
$lines.Add('=== PROCESSADOR ===')
$lines.Add("CPU: $($cpu.Name)")
$lines.Add("Nucleos: $($cpu.NumberOfCores)")
$lines.Add("Processadores logicos: $($cpu.NumberOfLogicalProcessors)")
$lines.Add('')
$lines.Add('=== MEMORIA ===')
$lines.Add("RAM instalada: $ramGB GB")
$lines.Add('')
$lines.Add('=== GRAFICOS ===')
foreach ($gpu in $gpus) {
  $lines.Add("GPU: $($gpu.Name)")
  $lines.Add("Driver: $($gpu.DriverVersion)")
  $lines.Add("Resolucao atual: $($gpu.CurrentHorizontalResolution) x $($gpu.CurrentVerticalResolution)")
  $lines.Add('')
}
$lines.Add('=== NOTAS ===')
$lines.Add('Relatorio criado localmente. Revise-o antes de partilhar.')
$lines.Add('Alguns campos podem surgir vazios dependendo do hardware ou dos drivers.')
$lines | Set-Content -Path $outputPath -Encoding UTF8
Write-Host "Relatorio criado: $outputPath" -ForegroundColor Green
Write-Host 'Revise o ficheiro antes de o partilhar.'
