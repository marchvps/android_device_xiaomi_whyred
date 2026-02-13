# PowerShell script to verify Android 16 updates
# Run this from the android_device_xiaomi_whyred directory

Write-Host "========================================" -ForegroundColor Magenta
Write-Host "Android 16 Update Verification Script" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Magenta
Write-Host ""

$errors = 0
$warnings = 0

# Function to check file content
function Check-FileContent {
    param(
        [string]$FilePath,
        [string]$Pattern,
        [string]$Description,
        [bool]$ShouldExist = $true
    )
    
    if (Test-Path $FilePath) {
        $content = Get-Content $FilePath -Raw
        $found = $content -match $Pattern
        
        if ($ShouldExist -and $found) {
            Write-Host "  ✓ $Description" -ForegroundColor Green
            return $true
        } elseif (-not $ShouldExist -and -not $found) {
            Write-Host "  ✓ $Description" -ForegroundColor Green
            return $true
        } else {
            if ($ShouldExist) {
                Write-Host "  ✗ $Description - NOT FOUND" -ForegroundColor Red
            } else {
                Write-Host "  ⚠ $Description - STILL PRESENT (should be updated)" -ForegroundColor Yellow
            }
            return $false
        }
    } else {
        Write-Host "  ✗ File not found: $FilePath" -ForegroundColor Red
        return $false
    }
}

# Check device/xiaomi/whyred
Write-Host "Checking device/xiaomi/whyred..." -ForegroundColor Cyan

if (Check-FileContent "device.mk" "android\.hardware\.keymaster@4\.1" "Keymaster 4.1") { } else { $errors++ }
if (Check-FileContent "device.mk" "android\.hardware\.usb@1\.3-service-qti" "USB service QTI") { } else { $errors++ }
if (Check-FileContent "device.mk" "PRODUCT_FULL_TREBLE_OVERRIDE" "Treble override") { } else { $warnings++ }
if (Check-FileContent "BoardConfig.mk" "BOARD_AVB_ENABLE" "AVB enabled") { } else { $warnings++ }
if (Check-FileContent "manifest.xml" "<version>4\.1</version>" "Manifest version format") { } else { $errors++ }
if (Check-FileContent "rootdir/etc/fstab.qcom" "formattable" "Fstab formattable flag") { } else { $warnings++ }

Write-Host ""

# Check device/xiaomi/sdm660-common
Write-Host "Checking device/xiaomi/sdm660-common..." -ForegroundColor Cyan

$commonPath = "..\android_device_xiaomi_sdm660-common"
if (Test-Path $commonPath) {
    if (Check-FileContent "$commonPath\sdm660.mk" "android\.hardware\.audio@7\.1" "Audio HAL 7.1") { } else { $errors++ }
    if (Check-FileContent "$commonPath\sdm660.mk" "android\.hardware\.camera\.provider@2\.6" "Camera HAL 2.6") { } else { $errors++ }
    if (Check-FileContent "$commonPath\sdm660.mk" "android\.hardware\.wifi@1\.6" "WiFi HAL 1.6") { } else { $errors++ }
    if (Check-FileContent "$commonPath\BoardConfigCommon.mk" "BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES" "Build flags") { } else { $warnings++ }
    if (Check-FileContent "$commonPath\BoardConfigCommon.mk" "BOARD_SEPOLICY_VERS\s*:=\s*34\.0" "SELinux 34.0") { } else { $errors++ }
    
    # Check for old versions (should NOT exist)
    if (Check-FileContent "$commonPath\sdm660.mk" "audio@6\.0" "Old Audio HAL removed" $false) { } else { $warnings++ }
    if (Check-FileContent "$commonPath\sdm660.mk" "camera\.provider@2\.[0-5]" "Old Camera HAL removed" $false) { } else { $warnings++ }
} else {
    Write-Host "  ⚠ sdm660-common directory not found" -ForegroundColor Yellow
    $warnings++
}

Write-Host ""

# Check vendor/xiaomi/whyred
Write-Host "Checking vendor/xiaomi/whyred..." -ForegroundColor Cyan

$vendorWhyred = "..\android_vendor_xiaomi_whyred"
if (Test-Path $vendorWhyred) {
    if (Test-Path "$vendorWhyred\whyred-vendor.mk") {
        if (Check-FileContent "$vendorWhyred\whyred-vendor.mk" "keymaster@4\.1" "Keymaster 4.1 in vendor") { } else { $warnings++ }
        if (Check-FileContent "$vendorWhyred\whyred-vendor.mk" "libqti-perfd-client" "Performance libs") { } else { $warnings++ }
    } else {
        Write-Host "  ℹ whyred-vendor.mk not found (might be auto-generated)" -ForegroundColor Gray
    }
} else {
    Write-Host "  ⚠ vendor/xiaomi/whyred directory not found" -ForegroundColor Yellow
    $warnings++
}

Write-Host ""

# Check vendor/xiaomi/sdm660-common
Write-Host "Checking vendor/xiaomi/sdm660-common..." -ForegroundColor Cyan

$vendorCommon = "..\android_vendor_xiaomi_sdm660-common"
if (Test-Path $vendorCommon) {
    if (Test-Path "$vendorCommon\sdm660-common-vendor.mk") {
        if (Check-FileContent "$vendorCommon\sdm660-common-vendor.mk" "audio@7\.1" "Audio HAL 7.1 in vendor") { } else { $warnings++ }
        if (Check-FileContent "$vendorCommon\sdm660-common-vendor.mk" "camera\.provider@2\.6" "Camera HAL 2.6 in vendor") { } else { $warnings++ }
    } else {
        Write-Host "  ℹ sdm660-common-vendor.mk not found (might be auto-generated)" -ForegroundColor Gray
    }
} else {
    Write-Host "  ⚠ vendor/xiaomi/sdm660-common directory not found" -ForegroundColor Yellow
    $warnings++
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Magenta
Write-Host "Verification Summary" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Magenta

if ($errors -eq 0 -and $warnings -eq 0) {
    Write-Host "✓ All checks passed! Ready to build." -ForegroundColor Green
} elseif ($errors -eq 0) {
    Write-Host "⚠ $warnings warning(s) found. Review recommended." -ForegroundColor Yellow
} else {
    Write-Host "✗ $errors error(s) and $warnings warning(s) found." -ForegroundColor Red
    Write-Host "Please review and fix the issues before building." -ForegroundColor Red
}

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Review any errors or warnings above" -ForegroundColor White
Write-Host "2. Extract vendor blobs if needed:" -ForegroundColor White
Write-Host "   ./extract-files.sh /path/to/stock/rom" -ForegroundColor Gray
Write-Host "3. Build:" -ForegroundColor White
Write-Host "   source build/envsetup.sh" -ForegroundColor Gray
Write-Host "   lunch lineage_whyred-ap2a-userdebug" -ForegroundColor Gray
Write-Host "   mka bacon" -ForegroundColor Gray
Write-Host ""
