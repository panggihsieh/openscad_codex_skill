param(
    [Parameter(Mandatory = $true)]
    [string]$InputScad,

    [string]$OutputDirectory = "renders",

    [string]$OpenScadPath = "C:\Program Files (x86)\OpenSCAD\openscad.com",

    [int]$Width = 900,
    [int]$Height = 700,
    [double]$Distance = 500
)

$ErrorActionPreference = "Stop"

$source = (Resolve-Path -LiteralPath $InputScad).Path
if (-not (Test-Path -LiteralPath $OpenScadPath -PathType Leaf)) {
    throw "OpenSCAD CLI not found: $OpenScadPath"
}

$output = [System.IO.Path]::GetFullPath($OutputDirectory)
[System.IO.Directory]::CreateDirectory($output) | Out-Null

$views = [ordered]@{
    isometric = "55,0,35"
    top       = "0,0,0"
    bottom    = "180,0,0"
    front     = "90,0,0"
    back      = "90,0,180"
    left      = "90,0,-90"
    right     = "90,0,90"
}

foreach ($view in $views.GetEnumerator()) {
    $target = Join-Path $output ($view.Key + ".png")
    $camera = "0,0,0,$($view.Value),$Distance"
    & $OpenScadPath --preview --autocenter --viewall `
        --imgsize "$Width,$Height" --camera $camera `
        -o $target $source

    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $target)) {
        throw "OpenSCAD failed to render $($view.Key) view."
    }
}

Get-ChildItem -LiteralPath $output -Filter "*.png" |
    Select-Object Name, Length, FullName

