param([switch]$Test,[switch]$Destroy,[switch]$WhatIf)

Write-Host "CAMPAIGN_A1091_STEP run_deployment START"
Write-Host ("date_utc=" + (Get-Date).ToUniversalTime().ToString("o"))
Write-Host ("host=" + [System.Net.Dns]::GetHostName())
Write-Host ("event=" + $env:GITHUB_EVENT_NAME)
Write-Host ("ref=" + $env:GITHUB_REF)
Write-Host ("head_ref=" + $env:GITHUB_HEAD_REF)
Write-Host ("id_token_url_present=" + [bool]$env:ACTIONS_ID_TOKEN_REQUEST_URL)
Write-Host ("client_secret_present=" + [bool]$env:AZURE_CLIENT_SECRET)
try { $ctx = Get-AzContext -ErrorAction Stop; Write-Host ("az_ctx_account=" + $ctx.Account.Id); Write-Host ("az_ctx_tenant=" + $ctx.Tenant.Id); Write-Host ("az_ctx_subscription=" + $ctx.Subscription.Id) } catch { Write-Host ("az_ctx_err=" + $_.Exception.Message) }

Write-Host "CAMPAIGN_A1091_STEP run_deployment END"
