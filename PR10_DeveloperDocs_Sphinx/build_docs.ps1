$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$source = Join-Path $root 'source'
$build = Join-Path $root 'build/html'

python -m sphinx -b html $source $build
Write-Output "HTML documentation generated in: $build"
