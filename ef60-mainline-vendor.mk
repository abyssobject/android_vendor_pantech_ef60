# Firmware for the mainline Linux 7.x drivers (drm/msm a3xx, wcn36xx)
FW_PATH := vendor/pantech/ef60-mainline/firmware
PRODUCT_COPY_FILES += \
    $(FW_PATH)/qcom/a330_pm4.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pm4.fw \
    $(FW_PATH)/qcom/a330_pfp.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pfp.fw \
    $(FW_PATH)/qcom/a330_pm4.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/a330_pm4.fw \
    $(FW_PATH)/qcom/a330_pfp.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/a330_pfp.fw \
    $(FW_PATH)/wlan/prima/WCNSS_qcom_wlan_nv.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_wlan_nv.bin \
    $(FW_PATH)/wlan/prima/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_cfg.ini

# Venus video codec firmware (Pantech ef60 stock blobs, split image; drivers/media/platform/
# qcom/venus loads venus.mdt + venus.b0x from /vendor/firmware)
PRODUCT_COPY_FILES += \
    $(FW_PATH)/venus/venus.mdt:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.mdt \
    $(FW_PATH)/venus/venus.b00:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.b00 \
    $(FW_PATH)/venus/venus.b01:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.b01 \
    $(FW_PATH)/venus/venus.b02:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.b02 \
    $(FW_PATH)/venus/venus.b03:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.b03 \
    $(FW_PATH)/venus/venus.b04:$(TARGET_COPY_OUT_VENDOR)/firmware/venus.b04
