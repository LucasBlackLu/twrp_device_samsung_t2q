#
# Copyright (C) 2020 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

ifneq ($(filter t2q, $(TARGET_DEVICE)),)

LOCAL_PATH := $(call my-dir)

# Override the twrp-common prepdecrypt.sh with the t2q OS security patch fix.
# qcom_decrypt's post-install `cp -Ra crypto/system` overwrites the ramdisk
# prepdecrypt.sh; this module runs after it (LOCAL_REQUIRED_MODULES) to apply
# the override that forces the OS security patch / version so the skeymaster
# TA accepts OS-created key blobs (otherwise INVALID_KEY_BLOB).
include $(CLEAR_VARS)
LOCAL_MODULE := t2q_prepdecrypt_override
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_PATH := $(TARGET_ROOT_OUT)/system/bin
LOCAL_REQUIRED_MODULES := qcom_decrypt
LOCAL_POST_INSTALL_CMD += cp -f $(LOCAL_PATH)/recovery/root/system/bin/prepdecrypt.sh $(TARGET_ROOT_OUT)/system/bin/prepdecrypt.sh
include $(BUILD_PHONY_PACKAGE)

include $(call all-makefiles-under,$(LOCAL_PATH))

endif
