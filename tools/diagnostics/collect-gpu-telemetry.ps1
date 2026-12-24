[CmdletBinding()]
param(
    [ValidateRange(1, 60)]
    [int]$IntervalSeconds = 1,
    [ValidateRange(1, 86400)]
    [int]$DurationSeconds = 60,
    [string]$OutputPath = ".\gpu-telemetry.csv"
)
$ErrorActionPreference = "Stop"

function Resolve-NvidiaSmi {
    $command = Get-Command "nvidia-smi.exe" -ErrorAction SilentlyContinue
    if ($command) { return $command.Source }
    $candidates = @(
        "$env:ProgramFiles\NVIDIA Corporation\NVSMI\nvidia-smi.exe",
        "$env:windir\System32\nvidia-smi.exe"
    )
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
    }
    return $null
}

$nvidiaSmi = Resolve-NvidiaSmi
if (-not $nvidiaSmi) {
    throw "nvidia-smi.exe was not found. Install/update the NVIDIA driver or add NVSMI to PATH. This collector currently supports NVIDIA GPUs only."
}

$outputFullPath = [System.IO.Path]::GetFullPath($OutputPath)
$outputDirectory = [System.IO.Path]::GetDirectoryName($outputFullPath)
if (-not (Test-Path -LiteralPath $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
}

$query = "name,utilization.gpu,memory.used,memory.total,temperature.gpu,clocks.gr,power.draw"
$fields = @("name", "utilization.gpu", "memory.used", "memory.total", "temperature.gpu", "clocks.gr", "power.draw")
$endAt = (Get-Date).AddSeconds($DurationSeconds)
$records = [System.Collections.Generic.List[object]]::new()

Write-Host "VODKA BETTER - GPU telemetry collector" -ForegroundColor Cyan
Write-Host "GPU query: $nvidiaSmi"
Write-Host "Sampling every $IntervalSeconds second(s) for $DurationSeconds second(s)."
Write-Host "Output: $outputFullPath"
Write-Host "Press Ctrl+C to stop early."
Write-Host ""

while ((Get-Date) -lt $endAt) {
    $timestamp = (Get-Date).ToString("o")
    $raw = & $nvidiaSmi "--query-gpu=$query" "--format=csv,noheader,nounits" 2>$null
    if ($LASTEXITCODE -ne 0 -or -not $raw) {
        Write-Warning "GPU query failed at $timestamp. The sample was skipped."
    } else {
        foreach ($line in $raw) {
            $values = $line -split ",\s*", $fields.Count
            if ($values.Count -ne $fields.Count) {
                Write-Warning "Unexpected nvidia-smi output; sample skipped: $line"
                continue
            }
            $record = [pscustomobject]@{
                Timestamp        = $timestamp
                GPU              = $values[0].Trim()
                GPUUtilization   = $values[1].Trim()
                MemoryUsedMiB    = $values[2].Trim()
                MemoryTotalMiB   = $values[3].Trim()
                TemperatureC     = $values[4].Trim()
                GraphicsClockMHz = $values[5].Trim()
                PowerDrawW       = $values[6].Trim()
            }
            $records.Add($record)
            Write-Host ("{0} | {1} | GPU {2}% | VRAM {3}/{4} MiB | {5} C" -f $timestamp, $record.GPU, $record.GPUUtilization, $record.MemoryUsedMiB, $record.MemoryTotalMiB, $record.TemperatureC)
        }
    }
    Start-Sleep -Seconds $IntervalSeconds
}

if ($records.Count -eq 0) {
    throw "No telemetry samples were collected. Check that the NVIDIA driver and nvidia-smi are working."
}
$records | Export-Csv -LiteralPath $outputFullPath -NoTypeInformation -Encoding UTF8
Write-Host ""
Write-Host "Saved $($records.Count) sample(s) to $outputFullPath" -ForegroundColor Green
