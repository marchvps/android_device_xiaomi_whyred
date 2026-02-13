# Master script to update all trees for Android 16
# Run this from the android_device_xiaomi_whyred directory

Write-Host "========================================" -ForegroundColor Magenta
Write-Host "Android 16 Update Script for Whyred" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Magenta
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "lineage_whyred.mk")) {
    Write-Host "Error: Please run this script from android_device_xiaomi_whyred directory" -ForegroundColor Red
    exit 1
}

Write-Host "Step 1: Updating device/xiaomi/whyred (current directory)" -ForegroundColor Yellow
Write-Host "  - Already updated!" -ForegroundColor Green
Write-Host ""

Write-Host "Step 2: Updating device/xiaomi/sdm660-common" -ForegroundColor Yellow
if (Test-Path "..\android_device_xiaomi_sdm660-common") {
    & .\update_sdm660_common.ps1
    Write-Host ""
} else {
    Write-Host "  - Directory not found, skipping..." -ForegroundColor Red
    Write-Host ""
}

Write-Host "Step 3: Updating vendor trees" -ForegroundColor Yellow
& .\update_vendor_trees.ps1
Write-Host ""

Write-Host "========================================" -ForegroundColor Magenta
Write-Host "All Updates Complete!" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Magenta
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Review all changes in each repository" -ForegroundColor White
Write-Host "2. Check git diff to see what was modified" -ForegroundColor White
Write-Host "3. Extract vendor blobs if needed:" -ForegroundColor White
Write-Host "   cd ..\android_device_xiaomi_whyred" -ForegroundColor Gray
Write-Host "   ./extract-files.sh /path/to/stock/rom" -ForegroundColor Gray
Write-Host "4. Build and test:" -ForegroundColor White
Write-Host "   source build/envsetup.sh" -ForegroundColor Gray
Write-Host "   lunch lineage_whyred-ap2a-userdebug" -ForegroundColor Gray
Write-Host "   mka bacon" -ForegroundColor Gray
Write-Host ""
Write-Host "Backup files created with .backup extension" -ForegroundColor Yellow
Write-Host "You can restore them if needed" -ForegroundColor Yellow
