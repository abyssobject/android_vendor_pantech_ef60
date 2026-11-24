Firmware for ef60 on mainline Linux. Origins:
- a330_pm4.fw / a330_pfp.fw: https://github.com/sky-vega-dev-team/vendor_pantech (lineage-21.0, b6eeb30) msm8974-common
- WCNSS_qcom_wlan_nv.bin / WCNSS_qcom_cfg.ini: https://github.com/sky-vega-dev-team/device_pantech_msm8974-common (lineage-21.0, 98567d1) wifi/
Modem/ADSP/WCNSS/Venus images are NOT copied: they are read from the device's own modem partition
(/vendor/firmware_mnt/image) at runtime.
