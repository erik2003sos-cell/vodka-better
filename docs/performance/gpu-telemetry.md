# GPU Telemetry Collector

The first VODKA BETTER utility is a standalone, read-only NVIDIA GPU telemetry collector.

It samples metrics exposed by the NVIDIA driver through nvidia-smi and writes them to a CSV file for later inspection. It does not modify driver settings, graphics settings, game files, or system configuration.

## Requirements

- Windows PowerShell 5.1 or newer.
- A supported NVIDIA GPU and installed NVIDIA driver.
- nvidia-smi.exe available on PATH, or in a standard NVIDIA NVSMI installation directory.

This initial collector is NVIDIA-only. AMD support may be added through a separate provider later.

## Metrics

Each sample records:

- Timestamp (local time with UTC offset).
- GPU name.
- GPU utilization percentage.
- Dedicated GPU memory used and total, in MiB.
- GPU temperature, in degrees Celsius.
- Graphics clock, in MHz.
- Power draw, in watts.

Values are retained as strings because the NVIDIA CLI may return N/A for metrics that are unavailable on a particular GPU or driver.

## Run

From the repository root:

    powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\diagnostics\collect-gpu-telemetry.ps1

Collect for five minutes at one-second intervals:

    powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\diagnostics\collect-gpu-telemetry.ps1 -IntervalSeconds 1 -DurationSeconds 300 -OutputPath .\results\gpu-session.csv

The script creates the output directory when necessary, runs for the configured duration, and then exports the collected samples.

## Interpretation

- High GPU utilization can indicate a GPU-limited workload, but must be interpreted alongside frame time and CPU behavior.
- High dedicated memory use is not automatically a problem. Look for pressure-related symptoms and compare with workload behavior.
- Temperature and power limits vary by GPU model and configuration.
- A single sample is not a benchmark. Compare repeatable sessions under equivalent conditions.

## Safety and scope

The collector is read-only and uses the vendor-provided nvidia-smi query interface. It does not inject into, hook, patch, or modify another application. Do not use CSV data as proof of a performance improvement without controlled before/after testing.
