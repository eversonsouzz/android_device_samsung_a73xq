#!/system/bin/sh
LOG=/tmp/k612_boot.log
echo "=== k612_mods $1 ===" >> $LOG
if [ "$1" = "stage1" ]; then
    mkdir -p /dev/pts
    mount -t devpts -o gid=5,mode=620 devpts /dev/pts 2>/dev/null || mount -t devpts devpts /dev/pts 2>/dev/null
    chmod 0666 /dev/ptmx 2>/dev/null
    /system/bin/modprobe -a -d /lib/modules cmd-db smem socinfo qcom-scm qcom_rpmh spmi-pmic-arb qcom-spmi-pmic nvmem_qcom-spmi-sdam nvmem_qfprom qfprom-sys arm_smmu qcom-pdc qcom-ipcc icc-bcm-voter icc-rpmh qnoc-yupik pinctrl-msm pinctrl-yupik pinctrl-spmi-gpio clk-qcom clk-dummy clk-rpmh clk-scmi gcc-sc7280 dispcc-sc7280 gpucc-sc7280 rpmh-regulator stub-regulator gdsc-regulator refgen i2c-algo-bit i2c-gpio i2c-msm-geni msm_gpi sec_core switch_class qcom-pon pm8941-pwrkey reboot-mode qcom-reboot-reason pmic-pon-log rtc-pm8xxx qcom_tsens qcom-spmi-temp-alarm qcom-spmi-adc5 sec_thermistor hwmon bcl_pmic5 qcom_hwspinlock qcom-cpufreq-hw qcom_cpucp qcom_lpm qcom_aoss qcom_stats qcom_q6v5_pas qcom_pd_mapper qrtr-smd glink_probe glink_pkt smp2p mem_buf gunyah_loader gic_intr_routing msm_geni_serial msm_qmp msm_sharedmem frpc-adsprpc altmode-glink qti_pmic_glink phy-generic phy-qcom-ufs-qmp-v4-yupik ufshcd-crypto-qti ufs-qcom sdhci-msm cqhci exfat_aurora sdfat ntfs3 sg ufs_sec_sysfs blk_sec_stats a52sxq_sd_ioerror qseecom_dlkm qseecom_proxy smcinvoke_dlkm si_core_module qce50_dlkm qcedev-mod_dlkm sps_drv sb-core sec_pd common_muic vbus_notifier usb_notify_layer pdic_notifier_module s2m_pdic_notifier_module usb_typec_manager mfd_s2mu106 muic_manager muic_s2mu106 s2mu106-usbpd leds-s2mu106 sec-battery s2mu106_fuelgauge s2mu106_charger s2mu106_pmeter sec-direct-charger sm5451-charger s2mpb03 qti-battery-charger phy-msm-snps-hs dwc3-msm a52sxq_usb_glue usb_notifier hid-samsung sched-walt zram zsmalloc ioncompat if_cb_manager subsys_compat a52sxq_bwcompat a52sxq_lpm_nodes a52sxq_mm_boost a52sxq_dsp_boot fsa4480_i2c wcd_usbss_i2c redriver >> $LOG 2>&1
elif [ "$1" = "stage2" ]; then
    /system/bin/modprobe -a -d /lib/modules msm_drm lcd sec_panel_notifier_v2 synaptics_ts sec_vibrator dc_vibrator sec_tsp_log sec_tsp_dumpkey sec_secure_touch sec_input_notifier sec_cmd sec_tclm_v2 sec_common_fn >> $LOG 2>&1
    chmod 0666 /sys/class/timed_output/vibrator/enable 2>/dev/null
    echo "=== STATUS ===" >> $LOG
    ls -la /sys/class/udc /dev/pts >> $LOG 2>&1
    echo "CPU temp z11: $(cat /sys/devices/virtual/thermal/thermal_zone11/temp 2>/dev/null)" >> $LOG
    mkdir -p /tmp/c
    if mount -t ext4 /dev/block/bootdevice/by-name/cache /tmp/c 2>/dev/null; then
        mkdir -p /tmp/c/recovery
        cp $LOG /tmp/c/recovery/k612_boot.log
        sync
        umount /tmp/c
    fi
fi
