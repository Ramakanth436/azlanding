param()

Write-Host "CAMPAIGN_A1091_STEP register_subscriptions START"
Write-Host ("date_utc=" + (Get-Date).ToUniversalTime().ToString("o"))
Write-Host ("host=" + [System.Net.Dns]::GetHostName())
Write-Host ("event=" + $env:GITHUB_EVENT_NAME)
Write-Host ("ref=" + $env:GITHUB_REF)
Write-Host ("head_ref=" + $env:GITHUB_HEAD_REF)
Write-Host ("id_token_url_present=" + [bool]$env:ACTIONS_ID_TOKEN_REQUEST_URL)
Write-Host ("client_secret_present=" + [bool]$env:AZURE_CLIENT_SECRET)
try { $ctx = Get-AzContext -ErrorAction Stop; Write-Host ("az_ctx_account=" + $ctx.Account.Id); Write-Host ("az_ctx_tenant=" + $ctx.Tenant.Id); Write-Host ("az_ctx_subscription=" + $ctx.Subscription.Id) } catch { Write-Host ("az_ctx_err=" + $_.Exception.Message) }
$out=$env:TEMP_SUBSCRIPTIONS_JSON_PATH; if(-not $out){$out="./src/data/subscriptions.json"}; New-Item -ItemType Directory -Force -Path (Split-Path $out) | Out-Null; Set-Content -Path $out -Value "[]"
try {
  $subs = @(Get-AzSubscription -ErrorAction Stop)
  Write-Host ("az_subscription_count=" + $subs.Count)
  foreach ($s in $subs) {
    $bytes=[Text.Encoding]::UTF8.GetBytes([string]$s.Id)
    $h=(Get-FileHash -InputStream ([IO.MemoryStream]::new($bytes)) -Algorithm SHA256).Hash.ToLower()
    Write-Host ("AZ_SUB sha256_12=" + $h.Substring(0,12) + " state=" + $s.State + " tenant=" + $s.TenantId)
  }
} catch { Write-Host ("az_subs_err=" + $_.Exception.Message) }
Write-Host "CAMPAIGN_A1091_STEP register_subscriptions END"
