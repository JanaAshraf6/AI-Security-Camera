# Run while Node-RED is stopped (Ctrl+C in its terminal).
# Back up flows.json and disable all flow tabs except Security Camera - Fresh.
$ErrorActionPreference = 'Stop'
$flowFile = Join-Path $env:USERPROFILE '.node-red\flows.json'
if (-not (Test-Path -LiteralPath $flowFile)) { throw "Cannot find $flowFile" }
$raw = Get-Content -LiteralPath $flowFile -Raw -Encoding UTF8
$nodes = @($raw | ConvertFrom-Json)
$fresh = @($nodes | Where-Object { $_.type -eq 'tab' -and $_.label -eq 'Security Camera - Fresh' })
if ($fresh.Count -ne 1) { throw "Expected exactly one 'Security Camera - Fresh' tab; found $($fresh.Count). Nothing changed." }
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$backup = "$flowFile.backup_$stamp"
Copy-Item -LiteralPath $flowFile -Destination $backup -ErrorAction Stop
$disabled = @()
foreach ($node in $nodes) {
    if ($node.type -eq 'tab' -and $node.id -ne $fresh[0].id) {
        $node | Add-Member -NotePropertyName disabled -NotePropertyValue $true -Force
        $disabled += $node.label
    }
    if ($node.type -eq 'tab' -and $node.id -eq $fresh[0].id) {
        $node | Add-Member -NotePropertyName disabled -NotePropertyValue $false -Force
    }
}
$json = ConvertTo-Json -InputObject $nodes -Depth 100
# UTF-8 without BOM
[System.IO.File]::WriteAllText($flowFile, $json, [System.Text.UTF8Encoding]::new($false))
Write-Host "Backup saved: $backup" -ForegroundColor Green
Write-Host "Active flow: Security Camera - Fresh" -ForegroundColor Green
Write-Host "Disabled flows: $($disabled -join ', ')" -ForegroundColor Yellow
Write-Host 'Now restart Node-RED with: node-red.cmd'
