# PowerShell script to update vendor trees for Android 16
# Run this from the android_device_xiaomi_whyred directory

$VENDOR_WHYRED = "..\android_vendor_xiaomi_whyred"
$VENDOR_COMMON = "..\android_vendor_xiaomi_sdm660-common"

Write-Host "Updating vendor trees for Android 16..." -ForegroundColor Green

# Update vendor/xiaomi/whyred
if (Test-Path $VENDOR_WHYRED) {
    Write-Host "`nUpdating vendor/xiaomi/whyred..." -ForegroundColor Cyan
    
    # Backup
    if (Test-Path "$VENDOR_WHYRED\whyred-vendor.mk") {
        Copy-Item "$VENDOR_WHYRED\whyred-vendor.mk" "$VENDOR_WHYRED\whyred-vendor.mk.backup"
    }
    
    # Update whyred-vendor.mk
    if (Test-Path "$VENDOR_WHYRED\whyred-vendor.mk") {
        $content = Get-Content "$VENDOR_WHYRED\whyred-vendor.mk" -Raw
        
        # Update keymaster references
        $content = $content -replace 'keymaster@3\.0', 'keymaster@4.1'
        
        # Add Android 16 required packages if not present
        if ($content -notmatch "libqti-perfd-client") {
            $content += @"

# Performance
PRODUCT_PACKAGES += \
    libqti-perfd-client \
    libqti_performance
"@
        }
        
        Set-Content "$VENDOR_WHYRED\whyred-vendor.mk" $content
        Write-Host "  - Updated whyred-vendor.mk" -ForegroundColor Green
    }
    
    # Update proprietary-files.txt if it exists
    if (Test-Path "$VENDOR_WHYRED\proprietary-files.txt") {
        Copy-Item "$VENDOR_WHYRED\proprietary-files.txt" "$VENDOR_WHYRED\proprietary-files.txt.backup"
        $content = Get-Content "$VENDOR_WHYRED\proprietary-files.txt" -Raw
        
        # Update keymaster paths
        $content = $content -replace 'keymaster@3\.0', 'keymaster@4.1'
        
        Set-Content "$VENDOR_WHYRED\proprietary-files.txt" $content
        Write-Host "  - Updated proprietary-files.txt" -ForegroundColor Green
    }
}

# Update vendor/xiaomi/sdm660-common
if (Test-Path $VENDOR_COMMON) {
    Write-Host "`nUpdating vendor/xiaomi/sdm660-common..." -ForegroundColor Cyan
    
    # Backup
    if (Test-Path "$VENDOR_COMMON\sdm660-common-vendor.mk") {
        Copy-Item "$VENDOR_COMMON\sdm660-common-vendor.mk" "$VENDOR_COMMON\sdm660-common-vendor.mk.backup"
    }
    
    # Update sdm660-common-vendor.mk
    if (Test-Path "$VENDOR_COMMON\sdm660-common-vendor.mk") {
        $content = Get-Content "$VENDOR_COMMON\sdm660-common-vendor.mk" -Raw
        
        # Update HAL references
        $content = $content -replace 'audio@6\.\d', 'audio@7.1'
        $content = $content -replace 'camera\.provider@2\.[0-5]', 'camera.provider@2.6'
        $content = $content -replace 'drm@1\.[0-3]', 'drm@1.4'
        $content = $content -replace 'health@2\.0', 'health@2.1'
        $content = $content -replace 'sensors@2\.0', 'sensors@2.1'
        $content = $content -replace 'wifi@1\.[0-5]', 'wifi@1.6'
        
        Set-Content "$VENDOR_COMMON\sdm660-common-vendor.mk" $content
        Write-Host "  - Updated sdm660-common-vendor.mk" -ForegroundColor Green
    }
    
    # Update proprietary-files.txt if it exists
    if (Test-Path "$VENDOR_COMMON\proprietary-files.txt") {
        Copy-Item "$VENDOR_COMMON\proprietary-files.txt" "$VENDOR_COMMON\proprietary-files.txt.backup"
        $content = Get-Content "$VENDOR_COMMON\proprietary-files.txt" -Raw
        
        # Update HAL paths
        $content = $content -replace 'audio@6\.\d', 'audio@7.1'
        $content = $content -replace 'camera\.provider@2\.[0-5]', 'camera.provider@2.6'
        
        Set-Content "$VENDOR_COMMON\proprietary-files.txt" $content
        Write-Host "  - Updated proprietary-files.txt" -ForegroundColor Green
    }
}

Write-Host "`nVendor tree updates complete!" -ForegroundColor Green
Write-Host "Backups saved with .backup extension" -ForegroundColor Yellow
Write-Host "`nNote: You may need to re-extract vendor blobs from a stock ROM" -ForegroundColor Cyan
Write-Host "Run: ./extract-files.sh /path/to/stock/rom" -ForegroundColor Cyan
