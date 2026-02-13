# Manual Update Guide for Android 16

If you prefer to manually update the files or the scripts don't work, follow this guide.

## Repository Structure

```
redmi/
├── android_device_xiaomi_whyred/          ✅ UPDATED
├── android_device_xiaomi_sdm660-common/   ⏳ UPDATE THIS
├── android_vendor_xiaomi_whyred/          ⏳ UPDATE THIS
├── android_vendor_xiaomi_sdm660-common/   ⏳ UPDATE THIS
├── android_hardware_qcom_display/         ℹ️ Usually OK as-is
└── hardware_qcom_media/                   ℹ️ Usually OK as-is
```

---

## Part 1: device/xiaomi/sdm660-common

### File 1: sdm660.mk

**Location**: `android_device_xiaomi_sdm660-common/sdm660.mk`

**Changes to make**:

1. Find the Audio HAL section and update versions:
```makefile
# OLD:
android.hardware.audio@6.0-impl
android.hardware.audio.effect@6.0-impl

# NEW:
android.hardware.audio@7.1-impl
android.hardware.audio.effect@7.0-impl
```

2. Find Camera HAL and update:
```makefile
# OLD:
android.hardware.camera.provider@2.4-impl
# or @2.5

# NEW:
android.hardware.camera.provider@2.6-impl
```

3. Find DRM HAL and update:
```makefile
# OLD:
android.hardware.drm@1.3-service.clearkey

# NEW:
android.hardware.drm@1.4-service.clearkey
```

4. Find Health HAL and update:
```makefile
# OLD:
android.hardware.health@2.0-impl
android.hardware.health@2.0-service

# NEW:
android.hardware.health@2.1-impl
android.hardware.health@2.1-service
```

5. Find Media C2 HAL and update:
```makefile
# OLD:
android.hardware.media.c2@1.0-service
# or @1.1

# NEW:
android.hardware.media.c2@1.2-service
```

6. Find Sensors HAL and update:
```makefile
# OLD:
android.hardware.sensors@2.0-service.multihal

# NEW:
android.hardware.sensors@2.1-service.multihal
```

7. Find WiFi HAL and update:
```makefile
# OLD:
android.hardware.wifi@1.5-service
# or any version below 1.6

# NEW:
android.hardware.wifi@1.6-service
```

8. Add at the end of the file (if not present):
```makefile
# Treble
PRODUCT_FULL_TREBLE_OVERRIDE := true

# VNDK
PRODUCT_USE_VNDK_OVERRIDE := true

# Enable updatable APEX
OVERRIDE_TARGET_FLATTEN_APEX := false

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 27
```

---

### File 2: BoardConfigCommon.mk

**Location**: `android_device_xiaomi_sdm660-common/BoardConfigCommon.mk`

**Changes to make**:

1. Find `BUILD_BROKEN_DUP_RULES` and add below it:
```makefile
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE := true
```

2. Find SELinux policy version and update:
```makefile
# OLD:
BOARD_SEPOLICY_VERS := 30.0
# or any older version

# NEW:
BOARD_SEPOLICY_VERS := 34.0
```

3. Find kernel cmdline section and add:
```makefile
BOARD_KERNEL_CMDLINE += androidboot.init_fatal_reboot_target=recovery
BOARD_KERNEL_CMDLINE += loop.max_part=7
```

4. Add at the end (if not present):
```makefile
# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
```

---

### File 3: manifest.xml

**Location**: `android_device_xiaomi_sdm660-common/manifest.xml`

**Changes to make**:

Replace the old `<fqname>` format with the new `<version>` + `<interface>` format.

**OLD FORMAT**:
```xml
<hal format="hidl">
    <name>android.hardware.keymaster</name>
    <transport>hwbinder</transport>
    <fqname>@3.0::IKeymasterDevice/default</fqname>
</hal>
```

**NEW FORMAT**:
```xml
<hal format="hidl">
    <name>android.hardware.keymaster</name>
    <transport>hwbinder</transport>
    <version>4.1</version>
    <interface>
        <name>IKeymasterDevice</name>
        <instance>default</instance>
    </interface>
</hal>
```

**Update these HALs**:

1. **Audio** - Change to version 7.1:
```xml
<hal format="hidl">
    <name>android.hardware.audio</name>
    <transport>hwbinder</transport>
    <version>7.1</version>
    <interface>
        <name>IDevicesFactory</name>
        <instance>default</instance>
    </interface>
</hal>
```

2. **Camera** - Change to version 2.6:
```xml
<hal format="hidl">
    <name>android.hardware.camera.provider</name>
    <transport>hwbinder</transport>
    <version>2.6</version>
    <interface>
        <name>ICameraProvider</name>
        <instance>legacy/0</instance>
    </interface>
</hal>
```

3. **DRM** - Change to version 1.4:
```xml
<hal format="hidl">
    <name>android.hardware.drm</name>
    <transport>hwbinder</transport>
    <version>1.4</version>
    <interface>
        <name>ICryptoFactory</name>
        <instance>default</instance>
    </interface>
    <interface>
        <name>IDrmFactory</name>
        <instance>default</instance>
    </interface>
</hal>
```

4. **Health** - Change to version 2.1:
```xml
<hal format="hidl">
    <name>android.hardware.health</name>
    <transport>hwbinder</transport>
    <version>2.1</version>
    <interface>
        <name>IHealth</name>
        <instance>default</instance>
    </interface>
</hal>
```

5. **Sensors** - Change to version 2.1:
```xml
<hal format="hidl">
    <name>android.hardware.sensors</name>
    <transport>hwbinder</transport>
    <version>2.1</version>
    <interface>
        <name>ISensors</name>
        <instance>default</instance>
    </interface>
</hal>
```

6. **WiFi** - Change to version 1.6:
```xml
<hal format="hidl">
    <name>android.hardware.wifi</name>
    <transport>hwbinder</transport>
    <version>1.6</version>
    <interface>
        <name>IWifi</name>
        <instance>default</instance>
    </interface>
</hal>
```

---

## Part 2: vendor/xiaomi/whyred

### File 1: whyred-vendor.mk

**Location**: `android_vendor_xiaomi_whyred/whyred-vendor.mk`

**Changes to make**:

1. Find any keymaster references and update:
```makefile
# OLD:
keymaster@3.0

# NEW:
keymaster@4.1
```

2. Add at the end (if not present):
```makefile
# Performance
PRODUCT_PACKAGES += \
    libqti-perfd-client \
    libqti_performance

# QTI Performance
PRODUCT_PACKAGES += \
    vendor.qti.hardware.perf@2.3
```

---

### File 2: proprietary-files.txt

**Location**: `android_vendor_xiaomi_whyred/proprietary-files.txt`

**Changes to make**:

Update keymaster paths:
```
# OLD:
vendor/lib64/hw/android.hardware.keymaster@3.0-impl-qti.so

# NEW:
vendor/lib64/hw/android.hardware.keymaster@4.1-impl-qti.so
```

**Note**: You'll need to extract these files from a stock ROM or newer vendor image.

---

## Part 3: vendor/xiaomi/sdm660-common

### File 1: sdm660-common-vendor.mk

**Location**: `android_vendor_xiaomi_sdm660-common/sdm660-common-vendor.mk`

**Changes to make**:

Update all HAL version references:
```makefile
# Audio
audio@6.0 → audio@7.1

# Camera
camera.provider@2.4 → camera.provider@2.6
camera.provider@2.5 → camera.provider@2.6

# DRM
drm@1.3 → drm@1.4

# Health
health@2.0 → health@2.1

# Sensors
sensors@2.0 → sensors@2.1

# WiFi
wifi@1.5 → wifi@1.6
```

---

### File 2: proprietary-files.txt

**Location**: `android_vendor_xiaomi_sdm660-common/proprietary-files.txt`

**Changes to make**:

Same as above - update all HAL version references in file paths.

---

## Part 4: Extract Vendor Blobs

After making all changes, you need to extract updated vendor blobs:

```bash
cd android_device_xiaomi_whyred
./extract-files.sh /path/to/stock/rom
```

Or if extracting from a device:
```bash
./extract-files.sh
```

---

## Part 5: Verify Changes

### Check device tree:
```bash
cd android_device_xiaomi_whyred
git diff
```

### Check common tree:
```bash
cd ../android_device_xiaomi_sdm660-common
git diff
```

### Check vendor trees:
```bash
cd ../android_vendor_xiaomi_whyred
git diff

cd ../android_vendor_xiaomi_sdm660-common
git diff
```

---

## Part 6: Build

```bash
# From your LineageOS source root
source build/envsetup.sh
lunch lineage_whyred-ap2a-userdebug
mka bacon
```

---

## Troubleshooting

### Build Error: "cannot find -landroid.hardware.xxx@X.X"

**Solution**: The HAL library is missing. Either:
1. Extract it from stock ROM
2. Build it from source (check if it's in hardware/interfaces)
3. Downgrade the HAL version temporarily

### Build Error: "VNDK library not found"

**Solution**: Add to BoardConfigCommon.mk:
```makefile
BOARD_VNDK_VERSION := current
```

### Boot Loop

**Solution**: Check logcat for errors:
```bash
adb logcat | grep -i "error\|fatal"
```

Common causes:
- Missing vendor blobs
- Incorrect fstab
- SELinux denials (check with `adb shell dmesg | grep avc`)

### Camera Not Working

**Solution**: 
1. Verify camera HAL version matches vendor blobs
2. Check camera shim library is present
3. Verify camera permissions in sepolicy

---

## Quick Reference: Version Updates

| Component | Old Version | New Version |
|-----------|-------------|-------------|
| Audio | 6.0 | 7.1 |
| Camera | 2.4/2.5 | 2.6 |
| DRM | 1.3 | 1.4 |
| Health | 2.0 | 2.1 |
| Keymaster | 3.0 | 4.1 |
| Media C2 | 1.0/1.1 | 1.2 |
| Sensors | 2.0 | 2.1 |
| WiFi | 1.5 | 1.6 |
| SELinux | 30.0 | 34.0 |

---

## Files Modified Summary

### device/xiaomi/whyred (✅ Already done)
- device.mk
- BoardConfig.mk
- lineage_whyred.mk
- manifest.xml
- rootdir/etc/fstab.qcom
- vendor.prop

### device/xiaomi/sdm660-common
- sdm660.mk
- BoardConfigCommon.mk
- manifest.xml

### vendor/xiaomi/whyred
- whyred-vendor.mk
- proprietary-files.txt

### vendor/xiaomi/sdm660-common
- sdm660-common-vendor.mk
- proprietary-files.txt

---

## Need Help?

1. Check LineageOS Wiki: https://wiki.lineageos.org
2. XDA Forums: https://forum.xda-developers.com
3. LineageOS Gerrit: https://review.lineageos.org
4. Android Source: https://source.android.com

Good luck with your build! 🚀
