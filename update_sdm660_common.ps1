# PowerShell script to update sdm660-common for Android 16
# Run this from the android_device_xiaomi_whyred directory

$SDM660_PATH = "..\android_device_xiaomi_sdm660-common"

Write-Host "Updating sdm660-common device tree for Android 16..." -ForegroundColor Green

# Backup original files
Write-Host "Creating backups..." -ForegroundColor Yellow
Copy-Item "$SDM660_PATH\sdm660.mk" "$SDM660_PATH\sdm660.mk.backup"
Copy-Item "$SDM660_PATH\BoardConfigCommon.mk" "$SDM660_PATH\BoardConfigCommon.mk.backup"
Copy-Item "$SDM660_PATH\manifest.xml" "$SDM660_PATH\manifest.xml.backup"

# Update sdm660.mk
Write-Host "Updating sdm660.mk..." -ForegroundColor Cyan
$content = Get-Content "$SDM660_PATH\sdm660.mk" -Raw

# Add Treble and VNDK flags if not present
if ($content -notmatch "PRODUCT_FULL_TREBLE_OVERRIDE") {
    $content += @"

# Treble
PRODUCT_FULL_TREBLE_OVERRIDE := true

# VNDK
PRODUCT_USE_VNDK_OVERRIDE := true

# Enable updatable APEX
OVERRIDE_TARGET_FLATTEN_APEX := false
"@
}

# Update Audio HAL to 7.1
$content = $content -replace 'android\.hardware\.audio@6\.\d', 'android.hardware.audio@7.1'
$content = $content -replace 'android\.hardware\.audio\.effect@6\.\d', 'android.hardware.audio.effect@7.0'

# Update Camera HAL to 2.6
$content = $content -replace 'android\.hardware\.camera\.provider@2\.[0-5]', 'android.hardware.camera.provider@2.6'

# Update DRM HAL to 1.4
$content = $content -replace 'android\.hardware\.drm@1\.[0-3]', 'android.hardware.drm@1.4'

# Update Health HAL to 2.1
$content = $content -replace 'android\.hardware\.health@2\.0', 'android.hardware.health@2.1'

# Update Media C2 to 1.2
$content = $content -replace 'android\.hardware\.media\.c2@1\.[0-1]', 'android.hardware.media.c2@1.2'

# Update Sensors HAL to 2.1
$content = $content -replace 'android\.hardware\.sensors@2\.0', 'android.hardware.sensors@2.1'

# Update WiFi HAL to 1.6
$content = $content -replace 'android\.hardware\.wifi@1\.[0-5]', 'android.hardware.wifi@1.6'

Set-Content "$SDM660_PATH\sdm660.mk" $content

# Update BoardConfigCommon.mk
Write-Host "Updating BoardConfigCommon.mk..." -ForegroundColor Cyan
$content = Get-Content "$SDM660_PATH\BoardConfigCommon.mk" -Raw

# Add build flags if not present
if ($content -notmatch "BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES") {
    $content = $content -replace '(BUILD_BROKEN_DUP_RULES\s*:=\s*true)', "`$1`nBUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true"
}

if ($content -notmatch "BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE") {
    $content = $content -replace '(BUILD_BROKEN_DUP_RULES\s*:=\s*true)', "`$1`nBUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE := true"
}

# Update SELinux policy version
$content = $content -replace 'BOARD_SEPOLICY_VERS\s*:=\s*\d+\.\d+', 'BOARD_SEPOLICY_VERS := 34.0'

# Add AVB if not present
if ($content -notmatch "BOARD_AVB_ENABLE") {
    $content += @"

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
"@
}

# Update kernel cmdline for Android 16
if ($content -notmatch "androidboot.init_fatal_reboot_target") {
    $content = $content -replace '(BOARD_KERNEL_CMDLINE\s*\+=.*)', "`$1`nBOARD_KERNEL_CMDLINE += androidboot.init_fatal_reboot_target=recovery"
}

Set-Content "$SDM660_PATH\BoardConfigCommon.mk" $content

# Update manifest.xml
Write-Host "Updating manifest.xml..." -ForegroundColor Cyan
$content = Get-Content "$SDM660_PATH\manifest.xml" -Raw

# Update HAL versions in manifest
$content = $content -replace '<fqname>@3\.0::IKeymasterDevice', '<version>4.1</version>
        <interface>
            <name>IKeymasterDevice</name>
            <instance>default</instance>
        </interface>
    </hal>
    <hal format="hidl">
        <name>android.hardware.keymaster</name>
        <transport>hwbinder</transport>
        <fqname>@3.0::IKeymasterDevice'

# Update audio HAL
$content = $content -replace '@6\.\d::IDevicesFactory', '@7.1::IDevicesFactory'

# Update camera HAL
$content = $content -replace '@2\.[0-5]::ICameraProvider', '@2.6::ICameraProvider'

# Update DRM HAL
$content = $content -replace 'android\.hardware\.drm.*@1\.[0-3]', 'android.hardware.drm" version="1.4'

# Update WiFi HAL
$content = $content -replace '@1\.[0-5]::IWifi', '@1.6::IWifi'

Set-Content "$SDM660_PATH\manifest.xml" $content

Write-Host "`nUpdate complete!" -ForegroundColor Green
Write-Host "Backups saved with .backup extension" -ForegroundColor Yellow
Write-Host "`nPlease review the changes and test build." -ForegroundColor Cyan
