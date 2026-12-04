param([string]$Url, [string]$Screenshot, [string]$ScreenshotSize = '1280,800')

$ErrorActionPreference = 'Stop'
$chrome = if ($IsWindows) {
    Join-Path $env:ProgramFiles 'Google/Chrome/Application/chrome.exe'
} else {
    (Get-Command google-chrome, chromium -ErrorAction SilentlyContinue | Select-Object -First 1).Source
}
if (!$chrome -or !(Test-Path -LiteralPath $chrome)) { throw 'Chrome or Chromium is required.' }

$testRoot = Join-Path ([IO.Path]::GetTempPath()) "taskora-browser-$([guid]::NewGuid())"
New-Item -ItemType Directory -Path $testRoot | Out-Null
try {
    $profile = Join-Path $testRoot 'profile'
    $browserArguments = @('--headless', '--disable-gpu', '--hide-scrollbars', "--user-data-dir=$profile")

    if ($Url) {
        # Mirror the live files, so the same behavioral suite exercises the deployed bytes.
        foreach ($name in 'index.html', 'style.css', 'script.js', 'robots.txt', 'sitemap.xml', 'humans.txt', 'images/yback.jpg', 'images/icon.png.png', 'images/radio-button.png', 'images/check-mark.png', 'assets/favicon.svg', 'assets/social-preview.png') {
            $target = Join-Path $testRoot $name
            New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
            Invoke-WebRequest -Uri ([uri]::new([uri]$Url, $name)) -OutFile $target -TimeoutSec 20
        }
    } else {
        & (Join-Path $PSScriptRoot 'stage-pages.ps1') -Destination $testRoot
    }

    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'browser-test.js') -Destination $testRoot
    $page = Join-Path $testRoot 'index.html'
    Add-Content -LiteralPath $page -Value '<script src="browser-test.js"></script>'
    $uri = [uri]::new($page).AbsoluteUri

    if ($Screenshot) {
        $target = [IO.Path]::GetFullPath($Screenshot)
        & $chrome @browserArguments "--window-size=$ScreenshotSize" "--screenshot=$target" "${uri}?capture" 2>$null | Out-Null
        if (!(Test-Path -LiteralPath $target)) { throw 'Screenshot capture failed.' }
        return
    }

    foreach ($stage in 'seed', 'restore', 'legacy') {
        $result = & $chrome @browserArguments '--window-size=500,800' --dump-dom "${uri}?$stage" 2>&1 | Select-String 'data-test-result=' | Select-Object -First 1
        if ("$result" -notmatch 'data-test-result="PASS"') { throw "Browser test $stage failed. $result" }
        Write-Host "PASS: browser $stage"
    }
} finally {
    $resolved = (Resolve-Path -LiteralPath $testRoot).Path
    $expected = Join-Path ([IO.Path]::GetTempPath()) 'taskora-browser-'
    if (!$resolved.StartsWith($expected, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Unexpected browser test directory: $resolved"
    }
    Remove-Item -LiteralPath $resolved -Recurse -Force -ErrorAction SilentlyContinue
}
