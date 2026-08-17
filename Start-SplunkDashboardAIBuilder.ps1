[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$App = Join-Path $Root "app\index.html"
$CatalogJson = Join-Path $Root "knowledge-base\splunk_query_catalog.json"
$CatalogJs = Join-Path $Root "app\splunk_query_catalog.js"
$ResolverJson = Join-Path $Root "knowledge-base\resolver_templates.json"
$ResolverJs = Join-Path $Root "app\resolver_templates.js"

function Get-QueryCount {
    param([string]$Path)
    try {
        $data = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
        return @($data.queries).Count
    }
    catch {
        throw "Could not read the embedded portable Knowledge Base: $Path"
    }
}

foreach ($required in @($App,$CatalogJson,$CatalogJs,$ResolverJson,$ResolverJs)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Production package is incomplete. Missing: $required"
    }
}

$count = Get-QueryCount $CatalogJson
if ($count -lt 100) {
    throw ("Production package does not contain the full portable Knowledge Base. " +
           "Embedded queries: " + $count + ". Expected a production catalog, not the bootstrap sample.")
}

Write-Host ""
Write-Host "SPLUNK CUSTOM DASHBOARD AI BUILDER" -ForegroundColor Cyan
Write-Host "=================================="
Write-Host "Edition : v1 Production-ready runtime"
Write-Host "Mode    : Fully local / No API required"
Write-Host ("Embedded Knowledge Base queries : " + $count)
Write-Host ""

Start-Process -FilePath $App
Write-Host "SUCCESS: Builder opened in your default browser." -ForegroundColor Green

