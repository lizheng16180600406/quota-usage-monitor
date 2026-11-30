$ErrorActionPreference = 'Stop'
$selfContained = "$env:USERPROFILE\.rustup\toolchains\stable-x86_64-pc-windows-gnu\lib\rustlib\x86_64-pc-windows-gnu\bin\self-contained"
$env:PATH = "D:\develop_software\llvm-mingw\llvm-mingw-20261117-ucrt-x86_64\bin;$env:PATH"
$env:CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER = "$selfContained\x86_64-w64-mingw32-gcc.exe"
$env:RUSTFLAGS = "-L native=D:\develop_software\quota-usage-monitor\target\extra-libs"
$env:QUOTA_SETTINGS_PAYLOAD = "D:\develop_software\quota-usage-monitor\target\settings-payload"
& "$env:USERPROFILE\.cargo\bin\cargo.exe" +stable-x86_64-pc-windows-gnu build --release --manifest-path D:\develop_software\quota-usage-monitor\Cargo.toml
Write-Host "Built: D:\develop_software\quota-usage-monitor\target\release\quota-usage.exe"
