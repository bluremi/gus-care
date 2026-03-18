# 1. Extract version from index.html (looking for the vYYYYMMDD-HHMM pattern)
$content = Get-Content -Path "index.html" -Raw
$versionMatch = [regex]::Match($content, 'v\d{8}-\d{4}')

if ($versionMatch.Success) {
    $version = $versionMatch.Value
    $archiveName = "schedule_$version.html"
    
    Write-Host "--- Starting Gus Care Publish Workflow ---" -ForegroundColor Cyan
    
    # 2. Create the archive copy
    Copy-Item -Path "index.html" -Destination $archiveName -Force
    Write-Host "✔ Created archive: $archiveName" -ForegroundColor Green
    
    # 3. Git Automation
    Write-Host "Updating GitHub..." -ForegroundColor Yellow
    git add .
    git commit -m "Update schedule to $version and archive"
    git push origin main
    
    Write-Host "--- Deployment Complete! ---" -ForegroundColor Cyan
    Write-Host "Live at: https://bluremi.github.io/gus-care/" -ForegroundColor Gray
} else {
    Write-Error "CRITICAL: Could not find a version number (vYYYYMMDD-HHMM) in index.html. Please ensure your <title> or a comment contains the version."
}