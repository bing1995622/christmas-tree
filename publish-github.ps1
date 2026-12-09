param(
  [Parameter(Mandatory = $true)][string]$Token,
  [string]$Repo = "mochi-tree",
  [string]$Description = "Naiwa (mochi frog) jumping onto a Christmas tree, spinning and giggling. Modified from xjsbx8/mochi-tree (MIT)."
)

$ErrorActionPreference = "Stop"
$api = "https://api.github.com"
$headers = @{
  Authorization          = "token $Token"
  "User-Agent"           = "naiwa-tree-deploy"
  Accept                 = "application/vnd.github+json"
}

Write-Host "[1/4] reading token owner ..."
$me = Invoke-RestMethod -Uri "$api/user" -Headers $headers -Method Get
$owner = $me.login
Write-Host "    user: $owner"

Write-Host "[2/4] creating repo $owner/$Repo ..."
try {
  $repoInfo = Invoke-RestMethod -Uri "$api/user/repos" -Headers $headers -Method Post -Body (@{
    name        = $Repo
    description = $Description
    private     = $false
    has_issues  = $true
    auto_init   = $false
  } | ConvertTo-Json) -ContentType "application/json"
  Write-Host "    created: $($repoInfo.html_url)"
} catch {
  Write-Host "    repo may already exist, continue: $($_.Exception.Message)"
}

function Put-File([string]$relPath, [string]$localPath) {
  $raw = [IO.File]::ReadAllBytes($localPath)
  $b64 = [Convert]::ToBase64String($raw)
  $body = @{ message = "add $relPath"; content = $b64; branch = "main" } | ConvertTo-Json -Compress
  try {
    Invoke-RestMethod -Uri "$api/repos/$owner/$Repo/contents/$relPath" -Headers $headers -Method Put -Body $body -ContentType "application/json" | Out-Null
    Write-Host "    uploaded $relPath"
  } catch {
    Write-Host "    skip $relPath ($($_.Exception.Message))"
  }
}

Write-Host "[3/4] uploading files ..."
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Put-File "index.html" (Join-Path $here "index.html")
Put-File "README.md"  (Join-Path $here "README.md")
if (Test-Path (Join-Path $here ".nojekyll")) { Put-File ".nojekyll" (Join-Path $here ".nojekyll") }

Write-Host "[4/4] enabling GitHub Pages ..."
Start-Sleep -Seconds 3
$body = @{ source = @{ branch = "main"; path = "/" } } | ConvertTo-Json -Compress
try {
  Invoke-RestMethod -Uri "$api/repos/$owner/$Repo/pages" -Headers $headers -Method Post -Body $body -ContentType "application/json" | Out-Null
  Write-Host "    pages enabled"
} catch {
  Write-Host "    pages: $($_.Exception.Message)"
  Write-Host "    open Settings -> Pages -> Deploy from a branch -> main / (root)"
}

Start-Sleep -Seconds 20
Write-Host ""
Write-Host "Site:  https://$owner.github.io/$Repo/"
Write-Host "Repo:  https://github.com/$owner/$Repo"
Write-Host "(Pages first build takes about 1 minute. Re-run GET /repos/$owner/$Repo/pages/builds if it 404s.)"
