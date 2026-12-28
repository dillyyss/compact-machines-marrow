$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Force build | Out-Null
    marrow test ./compactmachines --all-errors
    if ($LASTEXITCODE) { throw 'Tests failed' }
    marrow check ./compactmachines --strict-wiring
    if ($LASTEXITCODE) { throw 'Wiring failed' }
    marrow fuse --compile ./compactmachines --sdk $env:MARROW_SDK --mc 26.4.1 --release -o build/compact-machines.clot
    if ($LASTEXITCODE) { throw 'Compilation failed' }
    marrow inspect build/compact-machines.clot --content
    if ($LASTEXITCODE) { throw 'Content inspection failed' }
} finally { Pop-Location }
