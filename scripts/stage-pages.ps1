param([Parameter(Mandatory)][string]$Destination)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
New-Item -ItemType Directory -Force -Path $Destination | Out-Null

foreach ($name in 'index.html', 'style.css', 'script.js', 'robots.txt', 'sitemap.xml', 'humans.txt', 'NOTICE.md', 'LICENSE') {
    Copy-Item -LiteralPath (Join-Path $root $name) -Destination $Destination
}
foreach ($path in 'images/yback.jpg', 'images/icon.png.png', 'images/radio-button.png', 'images/check-mark.png', 'assets/favicon.svg', 'assets/social-preview.png') {
    $target = Join-Path $Destination $path
    New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
    Copy-Item -LiteralPath (Join-Path $root $path) -Destination $target
}
