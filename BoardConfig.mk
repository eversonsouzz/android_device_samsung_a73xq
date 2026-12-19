#
# Copyright (C) 2022 The Android Open Source Project
# Copyright (C) 2022 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := $(TARGET_CPU_VARIANT)
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a75

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := $(PRODUCT_PLATFORM)
TARGET_NO_BOOTLOADER := true

# Platform
TARGET_BOARD_PLATFORM := $(TARGET_BOOTLOADER_BOARD_NAME)
QCOM_BOARD_PLATFORMS += $(TARGET_BOARD_PLATFORM)

# Kernel
BOARD_CUSTOM_BOOTIMG_MK := $(DEVICE_PATH)/mkbootimg.mk

TARGET_KERNEL_ARCH := $(TARGET_ARCH)
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/$(BOARD_KERNEL_IMAGE_NAME)
BOARD_INCLUDE_RECOVERY_DTBO := true
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img

BOARD_KERNEL_CMDLINE := \
    androidboot.hardware=qcom \
    androidboot.memcg=1 \
    androidboot.usbcontroller=a600000.dwc3 \
    loop.max_part=7 \
    firmware_class.path=/vendor/firmware_mnt/image,/vendor/firmware,/vendor/firmware/cirrus,/vendor/firmware-modem/image \
    iptable_raw.raw_before_defrag=1 \
    ip6table_raw.raw_before_defrag=1 \
    printk.devkmsg=on \
    log_buf_len=1M \
    clk_ignore_unused \
    pd_ignore_unused \
    regulator_ignore_unused \
    androidboot.a73xq.k612vb=1 \
    androidboot.a73xq.k612phase=8 \
    androidboot.aurora.version=2.0 \
    androidboot.aurora.flavor=aosp \
    androidboot.first_stage_console=2
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_MKBOOTIMG_ARGS := \
    --dtb $(DEVICE_PATH)/prebuilt/dtb \
    --board SRPUH27A001 \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x02000000 \
    --tags_offset 0x01e00000 \
    --dtb_offset 0x01f00000 \
    --header_version 2
BOARD_ROOT_EXTRA_FOLDERS := \
    carrier \
    efs \
    omr \
    optics \
    prism \
    spu

# Android Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Samsung TS drivers (a73xq)
TW_LOAD_VENDOR_MODULES := "a52_modem_guard.ko a52sxq_bwcompat.ko a52sxq_dsp_boot.ko a52sxq_lpm_nodes.ko a52sxq_mm_boost.ko a52sxq_sd_ioerror.ko a52sxq_usb_glue.ko adsp_factory_dlkm.ko adsp_loader_dlkm.ko altmode-glink.ko apr_dlkm.ko arm_smmu.ko bam_dma.ko bcl_pmic5.ko blk_sec_stats.ko bolero_cdc_dlkm.ko bt_fm_slim.ko btpower.ko bwmon.ko camcc-sc7280.ko cfg80211.ko clk-dummy.ko clk-qcom.ko clk-rpmh.ko clk-scmi.ko cmd-db.ko cnss_nl.ko cnss_prealloc.ko cnss_utils.ko common_muic.ko cpu_hotplug.ko cpu_voltage_cooling.ko cpufreq_limit.ko cqhci.ko crm-v2.ko dc_vibrator.ko dcvs_fp.ko debug-regulator.ko debug_symbol.ko deferred-free-helper.ko dev_ril_bridge.ko dispcc-sc7280.ko drm_display_helper.ko dwc3-msm.ko eud.ko exfat_aurora.ko fingerprint.ko fingerprint_sysfs.ko frpc-adsprpc.ko fsa4480_i2c.ko gcc-sc7280.ko gdsc-regulator.ko gh_arm_drv.ko gh_dbl.ko gh_mem_notifier.ko gh_msgq.ko gh_rm_drv.ko gic_intr_routing.ko glink_pkt.ko glink_probe.ko governor_gpubw_mon.ko governor_msm_adreno_tz.ko gpucc-sc7280.ko gsim.ko gunyah_loader.ko hdmi_dlkm.ko heap_mem_ext_v01.ko hid-samsung.ko hwmon.ko i2c-algo-bit.ko i2c-gpio.ko i2c-msm-geni.ko icc-bcm-voter.ko icc-clk.ko icc-debug.ko icc-rpmh.ko icnss2.ko if_cb_manager.ko iommu-logger.ko ioncompat.ko lcd.ko leds-qti-flash.ko leds-s2mu106.ko llcc-qcom.ko machine_dlkm.ko mbhc_dlkm.ko mdt_loader.ko mem_buf.ko mem_buf_dev.ko mem_buf_msgq.ko memlat.ko mfd_s2mu106.ko minidump.ko msm-vidc.ko msm_dma_iommu_mapping.ko msm_drm.ko msm_ext_display.ko msm_geni_serial.ko msm_gpi.ko msm_memshare.ko msm_performance.ko msm_qmp.ko msm_sharedmem.ko msm_sysstats.ko muic_manager.ko muic_s2mu106.ko native_dlkm.ko ntfs3.ko nvmem_qcom-spmi-sdam.ko nvmem_qfprom.ko panel_event_notifier.ko pdic_notifier_module.ko pdr_interface.ko phy-generic.ko phy-msm-snps-hs.ko phy-qcom-ufs-qmp-v4-yupik.ko phy-qcom-ufs.ko pinctrl-msm.ko pinctrl-spmi-gpio.ko pinctrl-yupik.ko pinctrl_lpi_dlkm.ko pinctrl_wcd_dlkm.ko platform_dlkm.ko pm8941-pwrkey.ko pmic-pon-log.ko proxy-consumer.ko q6_dlkm.ko q6_notifier_dlkm.ko q6_pdr_dlkm.ko qce50_dlkm.ko qcedev-mod_dlkm.ko qcom-cpufreq-hw.ko qcom-dcvs.ko qcom-ipcc.ko qcom-pdc.ko qcom-pmu-lib.ko qcom-pon.ko qcom-reboot-reason.ko qcom-scm.ko qcom-spmi-adc5.ko qcom-spmi-pmic.ko qcom-spmi-temp-alarm.ko qcom-vadc-common.ko qcom_aoss.ko qcom_cpu_vendor_hooks.ko qcom_cpucp.ko qcom_dma_heaps.ko qcom_glink.ko qcom_glink_smem.ko qcom_glink_spss.ko qcom_hwspinlock.ko qcom_ice.ko qcom_iommu_debug.ko qcom_iommu_util.ko qcom_ipc_logging.ko qcom_llcc_pmu.ko qcom_lpm.ko qcom_pd_mapper.ko qcom_pdr_msg.ko qcom_pil_info.ko qcom_q6v5.ko qcom_q6v5_pas.ko qcom_ramdump.ko qcom_rpmh.ko qcom_scmi_client.ko qcom_scmi_vendor.ko qcom_smd.ko qcom_stats.ko qcom_sysmon.ko qcom_tsens.ko qcom_va_minidump.ko qfprom-sys.ko qmi_helpers.ko qnoc-qos.ko qnoc-yupik.ko qrtr-smd.ko qrtr.ko qseecom_dlkm.ko qseecom_proxy.ko qti-battery-charger.ko qti-regmap-debugfs.ko qti_cpufreq_cdev.ko qti_devfreq_cdev.ko qti_pmic_glink.ko qti_qmi_cdev.ko reboot-mode.ko redriver.ko refgen.ko rfkill.ko rpmh-regulator.ko rproc_qcom_common.ko rtc-pm8xxx.ko rx_macro_dlkm.ko s2m_pdic_notifier_module.ko s2mpb03.ko s2mu106-usbpd.ko s2mu106_charger.ko s2mu106_fuelgauge.ko s2mu106_pmeter.ko sb-core.ko sched-walt.ko sdfat.ko sdhci-msm.ko sec-battery.ko sec-direct-charger.ko sec_audio_sysfs.ko sec_cmd.ko sec_common_fn.ko sec_core.ko sec_input_notifier.ko sec_panel_notifier_v2.ko sec_pd.ko sec_secure_touch.ko sec_tclm_v2.ko sec_thermistor.ko sec_tsp_dumpkey.ko sec_tsp_log.ko sec_vibrator.ko secure_buffer.ko sg.ko si_core_module.ko slim-qcom-ngd-ctrl.ko slimbus.ko sm5451-charger.ko smcinvoke_dlkm.ko smem.ko smp2p.ko snd-soc-cirrus-amp.ko snd-soc-wm-adsp.ko snd_event_dlkm.ko socinfo.ko spmi-pmic-arb.ko sps_drv.ko stub-regulator.ko stub_dlkm.ko subsys_compat.ko switch_class.ko swr_ctrl_dlkm.ko swr_dlkm.ko swr_dmic_dlkm.ko swr_haptics_dlkm.ko synaptics_ts.ko thermal_pause.ko tx_macro_dlkm.ko ufs-qcom.ko ufs_sec_sysfs.ko ufshcd-crypto-qti.ko usb_f_gsi.ko usb_notifier.ko usb_notify_layer.ko usb_typec_manager.ko va_macro_dlkm.ko vbus_notifier.ko videocc-sc7280.ko wcd937x_dlkm.ko wcd938x_dlkm.ko wcd9xxx_dlkm.ko wcd_core_dlkm.ko wcd_usbss_i2c.ko wlan_firmware_service.ko wsa883x_dlkm.ko wsa_macro_dlkm.ko zram.ko zsmalloc.ko"
TW_LOAD_VENDOR_MODULES_EXCLUDE_GKI := false
TW_LOAD_VENDOR_BOOT_MODULES := false

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Partitions
BOARD_FLASH_BLOCK_SIZE := 131072 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_DTBOIMG_PARTITION_SIZE := 25165824
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 81788928

TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Dynamic partitions
BOARD_SUPER_PARTITION_SIZE := 12113149952
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 12108955648
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system odm product vendor

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_COPY_OUT_ODM := odm
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_COPY_OUT_PRODUCT := product
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_COPY_OUT_VENDOR := vendor

# Encryption
BOARD_USES_QCOM_FBE_DECRYPTION := true
BOARD_USES_METADATA_PARTITION := true

# Recovery
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
RECOVERY_SDCARD_ON_DATA := true

# Use mke2fs to create ext4 images
TARGET_USES_MKE2FS := true

# TWRP specific build flags
TW_THEME := portrait_hdpi
TW_SCREEN_BLANK_ON_BOOT := true
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_MAX_BRIGHTNESS := 486
TW_DEFAULT_BRIGHTNESS := 128
TW_CUSTOM_CPU_TEMP_PATH := "/sys/devices/virtual/thermal/thermal_zone50/temp"
TW_Y_OFFSET := 89
TW_H_OFFSET := -89
TW_NO_REBOOT_BOOTLOADER := true
TW_HAS_DOWNLOAD_MODE := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
TW_BACKUP_EXCLUSIONS := /data/fonts
TW_EXTRA_LANGUAGES := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INCLUDE_CRYPTO := false
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_LPDUMP := true
TW_INCLUDE_LPTOOLS := true
TW_FRAMERATE := 120

TW_NO_EXFAT_FUSE := true
