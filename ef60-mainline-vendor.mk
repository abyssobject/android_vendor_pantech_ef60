# Firmware for the mainline Linux 7.x drivers (drm/msm a3xx, wcn36xx)
FW_PATH := vendor/pantech/ef60-mainline/firmware
PRODUCT_COPY_FILES += \
    $(FW_PATH)/qcom/a330_pm4.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pm4.fw \
    $(FW_PATH)/qcom/a330_pfp.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/qcom/a330_pfp.fw \
    $(FW_PATH)/qcom/a330_pm4.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/a330_pm4.fw \
    $(FW_PATH)/qcom/a330_pfp.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/a330_pfp.fw \
    $(FW_PATH)/wlan/prima/WCNSS_qcom_wlan_nv.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_wlan_nv.bin \
    $(FW_PATH)/wlan/prima/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/firmware/wlan/prima/WCNSS_qcom_cfg.ini
