# Android 16 Update Package for Xiaomi Redmi Note 5 Pro (Whyred)

This package contains all the necessary scripts and documentation to update your Whyred device tree and vendor trees for Android 16 (LineageOS 23).

## 📦 What's Included

- ✅ **Device tree updates** (whyred) - Already applied
- 📜 **Automated update scripts** for common and vendor trees
- 📖 **Comprehensive documentation**
- ✔️ **Verification script** to check your updates

## 🚀 Quick Start (Automated)

### Option 1: Run All Updates at Once

```powershell
.\update_all_trees.ps1
```

This will update:
- device/xiaomi/sdm660-common
- vendor/xiaomi/whyred
- vendor/xiaomi/sdm660-common

### Option 2: Update Individually

```powershell
# Update common device tree
.\update_sdm660_common.ps1

# Update vendor trees
.\update_vendor_trees.ps1
```

### Verify Updates

```powershell
.\verify_updates.ps1
```

## 📖 Manual Update (Alternative)

If you prefer manual updates or the scripts don't work:

1. Read `MANUAL_UPDATE_GUIDE.md` for step-by-step instructions
2. Follow the guide for each repository
3. Run verification script when done

## 📋 Files in This Package

| File | Description |
|------|-------------|
| `update_all_trees.ps1` | Master script to update all trees |
| `update_sdm660_common.ps1` | Updates common device tree |
| `update_vendor_trees.ps1` | Updates vendor trees |
| `verify_updates.ps1` | Verifies all updates are correct |
| `ANDROID_16_UPDATES.md` | Summary of whyred device tree changes |
| `COMMON_TREE_UPDATES.md` | Detailed guide for common tree updates |
| `MANUAL_UPDATE_GUIDE.md` | Complete manual update instructions |
| `README_ANDROID16.md` | This file |

## 🔧 What Gets Updated

### HAL Version Updates

| Component | Old → New |
|-----------|-----------|
| Audio | 6.0 → 7.1 |
| Camera | 2.4/2.5 → 2.6 |
| DRM | 1.3 → 1.4 |
| Health | 2.0 → 2.1 |
| Keymaster | 3.0 → 4.1 |
| Media C2 | 1.0/1.1 → 1.2 |
| Sensors | 2.0 → 2.1 |
| WiFi | 1.5 → 1.6 |

### Build System Updates

- Added Treble and VNDK overrides
- Updated SELinux policy to 34.0
- Added AVB (Android Verified Boot)
- Added Android 16 build flags
- Updated fstab with formattable flags

### Vendor Updates

- Updated proprietary HAL references
- Added performance libraries
- Updated keymaster implementation

## 📁 Repository Structure

```
redmi/
├── android_device_xiaomi_whyred/          ✅ UPDATED
│   ├── device.mk
│   ├── BoardConfig.mk
│   ├── lineage_whyred.mk
│   ├── manifest.xml
│   ├── rootdir/etc/fstab.qcom
│   └── vendor.prop
│
├── android_device_xiaomi_sdm660-common/   ⏳ RUN SCRIPTS
│   ├── sdm660.mk
│   ├── BoardConfigCommon.mk
│   └── manifest.xml
│
├── android_vendor_xiaomi_whyred/          ⏳ RUN SCRIPTS
│   ├── whyred-vendor.mk
│   └── proprietary-files.txt
│
└── android_vendor_xiaomi_sdm660-common/   ⏳ RUN SCRIPTS
    ├── sdm660-common-vendor.mk
    └── proprietary-files.txt
```

## ⚙️ Build Instructions

After running the update scripts:

```bash
# 1. Extract vendor blobs (if needed)
cd android_device_xiaomi_whyred
./extract-files.sh /path/to/stock/rom

# 2. Navigate to your LineageOS source root
cd /path/to/lineageos/source

# 3. Setup environment
source build/envsetup.sh

# 4. Choose device
lunch lineage_whyred-ap2a-userdebug

# 5. Build
mka bacon
```

## 🧪 Testing Checklist

After building and flashing:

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

## 🔍 Troubleshooting

### Scripts Won't Run

**Error**: "Execution of scripts is disabled on this system"

**Solution**:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Build Errors

**Error**: "cannot find -landroid.hardware.xxx@X.X"

**Solution**: Extract vendor blobs from stock ROM or check if HAL is available in hardware/interfaces

**Error**: Boot loop after flashing

**Solution**: 
1. Check logcat: `adb logcat | grep -i error`
2. Check SELinux denials: `adb shell dmesg | grep avc`
3. Verify fstab is correct

### Camera Not Working

**Solution**:
1. Verify camera HAL version matches vendor blobs
2. Check camera shim library is present
3. Verify camera permissions in sepolicy

## 📚 Documentation

- **ANDROID_16_UPDATES.md** - What changed in whyred device tree
- **COMMON_TREE_UPDATES.md** - Detailed technical guide for common tree
- **MANUAL_UPDATE_GUIDE.md** - Step-by-step manual update instructions

## 🔗 Useful Links

- [LineageOS Wiki](https://wiki.lineageos.org)
- [Android Source](https://source.android.com)
- [XDA Forums - Whyred](https://forum.xda-developers.com/c/redmi-note-5-pro.7419/)
- [Android 16 CDD](https://source.android.com/docs/compatibility/16/android-16-cdd)

## ⚠️ Important Notes

1. **Backups**: All scripts create `.backup` files before modifying
2. **Vendor Blobs**: You may need to extract fresh blobs from stock ROM
3. **Testing**: Always test thoroughly before daily use
4. **SELinux**: Some denials may need policy updates
5. **Kernel**: Consider updating to 4.14 if available for better Android 16 support

## 🆘 Getting Help

If you encounter issues:

1. Run `verify_updates.ps1` to check for problems
2. Review the error messages carefully
3. Check the manual guide for specific solutions
4. Search XDA forums for similar issues
5. Check LineageOS Gerrit for recent changes

## 📝 Changelog

### Version 1.0 (February 2026)
- Initial Android 16 update package
- Updated all HAL versions
- Added build system flags
- Updated fstab for Android 16
- Added vendor property optimizations
- Created automated update scripts

## 👤 Device Information

- **Device**: Xiaomi Redmi Note 5 Pro
- **Codename**: whyred
- **SoC**: Qualcomm Snapdragon 636 (SDM636)
- **Launched**: February 2018 with Android 8.1
- **Target**: Android 16 (LineageOS 23)

## 📄 License

These scripts and documentation are provided as-is for the LineageOS community.
Device tree and vendor files maintain their original licenses (Apache 2.0).

---

**Good luck with your build! 🚀**

If you find this helpful, consider contributing back to the LineageOS project!
