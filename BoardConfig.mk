#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# inherit from common nile-common
-include device/sony/nile-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/voyager

# Display: 300 dpi, the same physical UI size as the XA2 at 320 and the XZ2C at 360 (about
# 0.75 x ppi; this 6.0" 2160x1080 panel is ~402 ppi). Stock is 420.
TARGET_SCREEN_DENSITY := 300

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Kernel
TARGET_KERNEL_CONFIG := voyager_defconfig

# MAC address setup
BOARD_HAS_MIRROR_MACADDRESS := true

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# inherit from the proprietary version
-include vendor/sony/voyager/BoardConfigVendor.mk

# Modem switcher default config (device/sony/nile-common/modem). Both the single- and the
# dual-SIM (_dsds_) sets ship; CustomizationSelector offers the one matching the SIM slots and
# maps this default to its counterpart in the other set.
NILE_MODEM_DEFAULT_CONFIG := amss_fsg_voyager_dsds_tar.mbn
