# Android 16 (LineageOS 23) Updates for Whyred

## Changes Applied

### 1. HAL Updates
- **Keymaster**: Upgraded from 3.0 to 4.1 for improved security
- **USB HAL**: Changed from generic service.basic to QTI-specific service
- **Manifest**: Updated to proper version format with interface definitions

### 2. Build System Updates
- Added `generic_ramdisk` inheritance for Android 16 compatibility
- Added `BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES` flag
- Added AVB (Android Verified Boot) configuration
- Added Treble and VNDK override flags

### 3. Filesystem Updates (fstab.qcom)
- Added `formattable` flag to data and cache partitions
- Added `reservedsize=128M` for userdata partitions
- Removed deprecated `encryptable=userdata` from SD card mount
- Cleaned up obsolete TODO comments

### 4. Vendor Properties
Added Android 16 optimizations:
- Bluetooth TWS+ and LPA support
- Display sensor type and SVI configuration
- Media codec optimization (ccodec)
- Performance library extension
- Radio power saving
- Sensor filtering
- Zygote critical window configuration

### 5. Product Configuration
- Added proper build description override
- Maintained Android 9 fingerprint for compatibility

## Testing Recommendations

1. **Boot Test**: Verify device boots successfully
2. **Encryption**: Test data encryption functionality
3. **USB**: Verify USB connectivity and file transfer
4. **Bluetooth**: Test Bluetooth pairing and audio
5. **Camera**: Verify camera functionality with HAL3
6. **Sensors**: Test all sensors (accelerometer, gyroscope, etc.)
7. **Storage**: Test SD card mounting and USB OTG

## Known Considerations

- Device launched with Android 8.1 (Oreo MR1)
- Using Android 9 fingerprint for app compatibility
- Snapdragon 636 platform (sdm660-common base)
- Non-A/B partition layout
- Metadata partition support enabled

## Next Steps

### 1. Update Common and Vendor Trees

You have three options:

**Option A - Automated (Recommended)**:
```powershell
.\update_all_trees.ps1
```

**Option B - Individual Scripts**:
```powershell
.\update_sdm660_common.ps1
.\update_vendor_trees.ps1
```

**Option C - Manual**:
Follow the instructions in `MANUAL_UPDATE_GUIDE.md`

### 2. Verify Updates

```powershell
.\verify_updates.ps1
```

### 3. Extract Vendor Blobs

```bash
./extract-files.sh /path/to/stock/rom
```

### 4. Build Commands

```bash
source build/envsetup.sh
lunch lineage_whyred-ap2a-userdebug
mka bacon
```

## References

- [LineageOS 23 Release](https://www.androidauthority.com/lineageos-23-release-3604073/)
- [Android 16 Compatibility Definition](https://source.android.com/docs/compatibility/16/android-16-cdd)
- Device: Xiaomi Redmi Note 5 Pro (whyred)
- SoC: Qualcomm Snapdragon 636 (SDM636)
