$ErrorActionPreference = 'Stop'
$api = "$env:GITHUB_API_URL/repos/$env:GITHUB_REPOSITORY"
$headers = @{ Authorization = "Bearer $env:GITHUB_TOKEN"; Accept = 'application/vnd.github+json' }
$repo = Invoke-RestMethod $api -Headers $headers
$branch = [uri]::EscapeDataString($repo.default_branch)
$ci = Invoke-RestMethod "$api/actions/workflows/ci.yml/runs?branch=$branch&event=push&status=completed&per_page=1" -Headers $headers
$pages = Invoke-RestMethod "$api/actions/workflows/deploy-pages.yml/runs?branch=$branch&status=completed&per_page=1" -Headers $headers
$ciStatus = $ci.workflow_runs | Select-Object -First 1 -ExpandProperty conclusion
$pagesStatus = $pages.workflow_runs | Select-Object -First 1 -ExpandProperty conclusion
$guideCount = @(Get-ChildItem docs -Filter '*.md' -File -Recurse).Count
$lines = @(
    '<!-- taskora-status:start -->'
    "| Stars | Forks | Documentation guides | CI | Pages |"
    "| ---: | ---: | ---: | --- | --- |"
    "| $($repo.stargazers_count) | $($repo.forks_count) | $guideCount | $($ciStatus ?? 'Pending') | $($pagesStatus ?? 'Pending') |"
    '<!-- taskora-status:end -->'
)
$readme = Get-Content -Raw README.md
$updated = [regex]::Replace($readme, '(?s)<!-- taskora-status:start -->.*?<!-- taskora-status:end -->', ($lines -join "`n"))
if ($updated -ne $readme) {
    [IO.File]::WriteAllText((Join-Path $PWD 'README.md'), $updated)
}
