
# init
repo init -u https://github.com/Nexus-ROM/android_manifest -b lineage-23.0 --git-lfs --depth 1
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags --optimized-fetch --prune

# Device
git clone -b A16 https://github.com/SM6225-Motorola/device_motorola_devon device/motorola/devon
git clone -b A16 https://github.com/SM6225-Motorola/device_motorola_hawao device/motorola/hawao
git clone -b A16 https://github.com/SM6225-Motorola/device_motorola_rhode device/motorola/rhode
git clone -b A16 https://github.com/SM6225-Motorola/device_motorola_sm6225-common device/motorola/sm6225-common

# Vendor
git clone -b lineage-23.0 https://github.com/TheMuppets/proprietary_vendor_motorola_devon vendor/motorola/devon
git clone -b lineage-23.0 https://github.com/TheMuppets/proprietary_vendor_motorola_hawao vendor/motorola/hawao
git clone -b lineage-23.0 https://github.com/TheMuppets/proprietary_vendor_motorola_rhode vendor/motorola/rhode
git clone -b lineage-23.0 https://github.com/TheMuppets/proprietary_vendor_motorola_sm6225-common vendor/motorola/sm6225-common

#Kernel & Hardware
git clone -b lineage-23.0 https://github.com/LineageOS/android_kernel_motorola_sm6225 kernel/motorola/sm6225
git clone -b A16 https://github.com/SM6225-Motorola/hardware_dolby hardware/dolby
git clone -b lineage-23.0 https://github.com/LineageOS/android_hardware_motorola hardware/motorola

# Camera
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoSignatureApp vendor/motorola/MotoSignatureApp
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotorolaSettingsProvider vendor/motorola/MotorolaSettingsProvider
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoPhotoEditor vendor/motorola/MotoPhotoEditor
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera-common vendor/motorola/MotCamera-common
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera4-bengal vendor/motorola/MotCamera4-bengal
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCameraAI-common vendor/motorola/MotCameraAI-common
git clone -b android-15 https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera3AI-bengal vendor/motorola/MotCamera3AI-bengal

# KSU-Next
cd kernel/motorola/sm6225
curl -LSs "https://raw.githubusercontent.com/rifsxd/KernelSU-Next/next/kernel/setup.sh" | bash -
cd ../../..

# Build
. build/envsetup.sh
brunch rhode
