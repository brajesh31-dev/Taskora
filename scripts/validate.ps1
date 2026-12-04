$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$stage = Join-Path ([IO.Path]::GetTempPath()) "taskora-stage-$([guid]::NewGuid())"

function Assert-PathReference($base, $reference) {
    if ($reference -match '^(https?:|mailto:|#)') { return }
    $path = [uri]::UnescapeDataString(($reference -split '#|\?')[0])
    if ($path -and !(Test-Path -LiteralPath (Join-Path $base $path))) {
        throw "Missing reference '$reference' from $base"
    }
}

try {
    & (Join-Path $PSScriptRoot 'stage-pages.ps1') -Destination $stage
    $index = Get-Content -Raw (Join-Path $stage 'index.html')
    $style = Get-Content -Raw (Join-Path $stage 'style.css')

    foreach ($match in [regex]::Matches($index, '(?:href|src)="([^"]+)"')) {
        Assert-PathReference $stage $match.Groups[1].Value
    }
    foreach ($match in [regex]::Matches($style, 'url\(([^)]+)\)')) {
        Assert-PathReference $stage $match.Groups[1].Value
    }
    foreach ($file in Get-ChildItem $root -Filter '*.md' -File) {
        foreach ($match in [regex]::Matches((Get-Content -Raw $file), '\]\(([^)\s]+)\)')) {
            Assert-PathReference $file.DirectoryName $match.Groups[1].Value
        }
    }
    foreach ($file in Get-ChildItem (Join-Path $root 'docs') -Filter '*.md' -File -Recurse) {
        foreach ($match in [regex]::Matches((Get-Content -Raw $file), '\]\(([^)\s]+)\)')) {
            Assert-PathReference $file.DirectoryName $match.Groups[1].Value
        }
    }
    foreach ($relative in 'sitemap.xml', 'assets/favicon.svg', 'assets/logo.svg', 'assets/social-preview.svg', 'assets/banner.svg', 'docs/taskora-architecture.svg') {
        [xml](Get-Content -Raw (Join-Path $root $relative)) | Out-Null
    }
    $json = [regex]::Match($index, '(?s)<script type="application/ld\+json">(.*?)</script>').Groups[1].Value
    $metadata = $json | ConvertFrom-Json
    if ($metadata.'@graph'.Count -ne 2) { throw 'Missing structured data.' }

    foreach ($workflow in Get-ChildItem (Join-Path $root '.github/workflows') -Filter '*.yml') {
        foreach ($match in Select-String -LiteralPath $workflow -Pattern '^\s*-?\s*uses:\s*(\S+)' -AllMatches) {
            foreach ($reference in $match.Matches.Groups[1].Value) {
                if ($reference -notmatch '@[a-f0-9]{40}$') { throw "Unpinned action in $($workflow.Name): $reference" }
            }
        }
    }

    Write-Host 'PASS: static build, asset paths, local documentation links and structured metadata and pinned Actions'
} finally {
    if (Test-Path -LiteralPath $stage) {
        $resolved = (Resolve-Path -LiteralPath $stage).Path
        $expected = Join-Path ([IO.Path]::GetTempPath()) 'taskora-stage-'
        if (!$resolved.StartsWith($expected, [StringComparison]::OrdinalIgnoreCase)) {
            throw "Unexpected staging directory: $resolved"
        }
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
