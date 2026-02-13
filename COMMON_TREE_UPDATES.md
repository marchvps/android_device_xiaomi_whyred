# Common Device Tree & Vendor Tree Updates for Android 16

## Overview

Your whyred device tree depends on:
1. **device/xiaomi/sdm660-common** - Common device tree for SDM660 devices
2. **vendor/xiaomi/whyred** - Proprietary vendor blobs
3. **vendor/xiaomi/sdm660-common** - Common vendor blobs (if exists)

## 1. device/xiaomi/sdm660-common Updates

### Critical Files to Update:

#### A. sdm660.mk (Main Device Configuration)
```makefile
# Update HAL versions
PRODUCT_PACKAGES += \
    android.hardware.audio@7.1-impl \
    android.hardware.audio.effect@7.0-impl \
    android.hardware.bluetooth.audio-impl \
    android.hardware.camera.provider@2.6-impl \
    android.hardware.drm@1.4-service.clearkey \
    android.hardware.graphics.mapper@4.0-impl-qti-display \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service \
    android.hardware.media.c2@1.2-service \
    android.hardware.neuralnetworks@1.3-service-sample-all \
    android.hardware.power-service-qti \
    android.hardware.sensors@2.1-service.multihal \
    android.hardware.thermal@2.0-service.qti \
    android.hardware.wifi@1.6-service

# Add Android 16 specific flags
PRODUCT_FULL_TREBLE_OVERRIDE := true
PRODUCT_USE_VNDK_OVERRIDE := true

# Enable updatable APEX
OVERRIDE_TARGET_FLATTEN_APEX := false

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 27
```

#### B. BoardConfigCommon.mk
```makefile
# Add Android 16 build flags
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_VENDOR_PROPERTY_NAMESPACE := true

# Kernel - Update to latest version if available
BOARD_KERNEL_CMDLINE += androidboot.init_fatal_reboot_target=recovery
BOARD_KERNEL_CMDLINE += loop.max_part=7

# Partitions - Update sizes for Android 16
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3221225472
BOARD_VENDORIMAGE_PARTITION_SIZE := 2147483648
BOARD_FLASH_BLOCK_SIZE := 131072

# Enable dynamic partitions
BOARD_SUPER_PARTITION_SIZE := 5368709120
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 5364514816
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product vendor odm

# SELinux - Update policy version
BOARD_SEPOLICY_VERS := 34.0
SELINUX_IGNORE_NEVERALLOWS := true

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
```

#### C. manifest.xml (Common HAL Manifest)
Update all HAL versions:
```xml
<manifest version="2.0" type="device">
    <!-- Audio -->
    <hal format="hidl">
        <name>android.hardware.audio</name>
        <transport>hwbinder</transport>
        <version>7.1</version>
        <interface>
            <name>IDevicesFactory</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Bluetooth -->
    <hal format="hidl">
        <name>android.hardware.bluetooth</name>
        <transport>hwbinder</transport>
        <version>1.1</version>
        <interface>
            <name>IBluetoothHci</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Camera -->
    <hal format="hidl">
        <name>android.hardware.camera.provider</name>
        <transport>hwbinder</transport>
        <version>2.6</version>
        <interface>
            <name>ICameraProvider</name>
            <instance>legacy/0</instance>
        </interface>
    </hal>
    
    <!-- DRM -->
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
    
    <!-- Graphics -->
    <hal format="hidl">
        <name>android.hardware.graphics.allocator</name>
        <transport>hwbinder</transport>
        <version>4.0</version>
        <interface>
            <name>IAllocator</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <hal format="hidl">
        <name>android.hardware.graphics.mapper</name>
        <transport arch="32+64">passthrough</transport>
        <version>4.0</version>
        <interface>
            <name>IMapper</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Health -->
    <hal format="hidl">
        <name>android.hardware.health</name>
        <transport>hwbinder</transport>
        <version>2.1</version>
        <interface>
            <name>IHealth</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Media C2 -->
    <hal format="hidl">
        <name>android.hardware.media.c2</name>
        <transport>hwbinder</transport>
        <version>1.2</version>
        <interface>
            <name>IComponentStore</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Power -->
    <hal format="aidl">
        <name>android.hardware.power</name>
        <version>3</version>
        <interface>
            <name>IPower</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Sensors -->
    <hal format="hidl">
        <name>android.hardware.sensors</name>
        <transport>hwbinder</transport>
        <version>2.1</version>
        <interface>
            <name>ISensors</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- Thermal -->
    <hal format="hidl">
        <name>android.hardware.thermal</name>
        <transport>hwbinder</transport>
        <version>2.0</version>
        <interface>
            <name>IThermal</name>
            <instance>default</instance>
        </interface>
    </hal>
    
    <!-- WiFi -->
    <hal format="hidl">
        <name>android.hardware.wifi</name>
        <transport>hwbinder</transport>
        <version>1.6</version>
        <interface>
            <name>IWifi</name>
            <instance>default</instance>
        </interface>
    </hal>
</manifest>
```

#### D. sepolicy (SELinux Policies)
Create/update `sepolicy/vendor/file_contexts`:
```
# Android 16 specific contexts
/(vendor|system/vendor)/bin/hw/android\.hardware\.power-service\.qti    u:object_r:hal_power_default_exec:s0
/(vendor|system/vendor)/bin/hw/android\.hardware\.thermal@2\.0-service\.qti    u:object_r:hal_thermal_default_exec:s0
```

#### E. rootdir/etc/init.qcom.rc
Add Android 16 init services:
```
# Power HAL
service vendor.power-hal-aidl /vendor/bin/hw/android.hardware.power-service.qti
    class hal
    user root
    group system radio

# Thermal HAL
service vendor.thermal-hal-2-0 /vendor/bin/hw/android.hardware.thermal@2.0-service.qti
    class hal
    user system
    group system
```

## 2. vendor/xiaomi/whyred Updates

### A. whyred-vendor.mk
```makefile
# Update vendor blobs path structure for Android 16
PRODUCT_COPY_FILES += \
    vendor/xiaomi/whyred/proprietary/vendor/lib64/hw/android.hardware.keymaster@4.1-impl-qti.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/android.hardware.keymaster@4.1-impl-qti.so

# Add missing Android 16 required blobs
PRODUCT_PACKAGES += \
    libqti-perfd-client \
    libqti_performance \
    vendor.qti.hardware.perf@2.3
```

### B. BoardConfigVendor.mk
```makefile
# No major changes needed, but verify:
USE_CAMERA_STUB := false
```

### C. proprietary-files.txt
Update to extract newer HAL versions:
```
# Audio
vendor/lib64/hw/audio.primary.sdm660.so
vendor/lib64/libaudioroute.so

# Camera
vendor/lib64/hw/camera.sdm660.so
vendor/lib64/libmmcamera2_stats_modules.so

# DRM
vendor/lib64/libdrmfs.so
vendor/lib64/libdrmtime.so

# Graphics
vendor/lib64/hw/gralloc.sdm660.so
vendor/lib64/hw/vulkan.sdm660.so

# Keymaster
vendor/lib64/hw/android.hardware.keymaster@4.1-impl-qti.so
vendor/lib64/libkeymasterdeviceutils.so
vendor/lib64/libkeymasterprovision.so
vendor/lib64/libkeymasterutils.so

# Power
vendor/bin/hw/android.hardware.power-service.qti
vendor/etc/powerhint.json

# Sensors
vendor/lib64/hw/android.hardware.sensors@2.1-impl.so
vendor/lib64/libsensorslog.so

# Thermal
vendor/bin/hw/android.hardware.thermal@2.0-service.qti
vendor/etc/thermal-engine.conf

# WiFi
vendor/bin/hw/android.hardware.wifi@1.6-service
vendor/etc/wifi/WCNSS_qcom_cfg.ini
```

## 3. Extraction & Build Process

### Extract Updated Blobs
```bash
cd device/xiaomi/whyred
./extract-files.sh /path/to/stock/rom/or/device
```

### Update SHA1 Checksums
```bash
python3 update-sha1sums.py
```

### Build Commands
```bash
source build/envsetup.sh
lunch lineage_whyred-ap2a-userdebug
mka bacon
```

## 4. Testing Checklist

After updating common trees:
- [ ] Device boots to system
- [ ] Audio playback and recording
- [ ] Bluetooth pairing and audio
- [ ] Camera (front and rear)
- [ ] WiFi connectivity
- [ ] Mobile data and calls
- [ ] GPS/Location
- [ ] Sensors (accelerometer, gyroscope, proximity, light)
- [ ] Charging and battery stats
- [ ] USB connectivity (MTP, PTP, USB tethering)
- [ ] Fingerprint sensor
- [ ] IR blaster
- [ ] SD card mounting
- [ ] Encryption/Decryption

## 5. Common Issues & Solutions

### Issue: Boot loop
**Solution**: Check kernel compatibility, verify fstab, check SELinux denials in logcat

### Issue: No audio
**Solution**: Update audio HAL to 7.1, verify audio policy configuration

### Issue: Camera crashes
**Solution**: Update camera provider to 2.6, check camera shim library

### Issue: WiFi not working
**Solution**: Update WiFi HAL to 1.6, verify firmware paths

### Issue: Fingerprint not working
**Solution**: Keep existing fingerprint HAL (vendor-specific), don't update

## 6. Repository Structure

```
device/xiaomi/
├── sdm660-common/          # Common device tree (UPDATE THIS)
│   ├── BoardConfigCommon.mk
│   ├── sdm660.mk
│   ├── manifest.xml
│   ├── rootdir/
│   ├── sepolicy/
│   └── ...
└── whyred/                 # Device-specific tree (ALREADY UPDATED)
    ├── BoardConfig.mk
    ├── device.mk
    ├── lineage_whyred.mk
    └── ...

vendor/xiaomi/
├── sdm660-common/          # Common vendor blobs (UPDATE IF EXISTS)
│   └── sdm660-common-vendor.mk
└── whyred/                 # Device vendor blobs (UPDATE THIS)
    ├── whyred-vendor.mk
    ├── BoardConfigVendor.mk
    └── proprietary/
```

## 7. Key Android 16 Changes to Implement

1. **HIDL to AIDL Migration** (where applicable):
   - Power HAL: HIDL → AIDL
   - Thermal HAL: Keep HIDL 2.0 (sufficient)
   
2. **Updated HAL Versions**:
   - Audio: 7.1
   - Camera: 2.6
   - DRM: 1.4
   - Graphics Mapper: 4.0
   - Health: 2.1
   - Media C2: 1.2
   - Sensors: 2.1
   - WiFi: 1.6

3. **Build System**:
   - Enable dynamic partitions properly
   - Update SELinux policy version to 34.0
   - Add Android 16 build flags

4. **Kernel**:
   - Minimum: Linux 4.9 (current for SDM660)
   - Recommended: Update to 4.14 if available
   - Add Android 16 kernel configs

## Next Steps

1. Clone/update `device/xiaomi/sdm660-common` repository
2. Apply changes listed in section 1
3. Clone/update `vendor/xiaomi/whyred` repository  
4. Apply changes listed in section 2
5. Extract latest vendor blobs from stock ROM
6. Build and test

## References

- [Android HAL Documentation](https://source.android.com/docs/core/architecture/hal)
- [LineageOS Device Tree Guide](https://wiki.lineageos.org/devices/)
- [Android 16 CDD](https://source.android.com/docs/compatibility/16/android-16-cdd)
