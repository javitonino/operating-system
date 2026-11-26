################################################################################
#
# WuQi WQ9201S Wi-Fi/Bluetooth
#
################################################################################

# deb_source branch of Seeed's Armbian extension repository
WQ9201S_VERSION = d53b0dec60cbec1441c5c8880a87f38b2a59a323
WQ9201S_SITE = $(call github,seeed-studio,seeed_armbian_extension,$(WQ9201S_VERSION))
WQ9201S_LICENSE = GPL-2.0 (driver), PROPRIETARY (firmware)
WQ9201S_LICENSE_FILES = wq9201s-wifi-bt-dkms/debian/copyright
WQ9201S_MODULE_SUBDIRS = wq9201s-wifi-bt-dkms/src/wifi/rwnx_drv

WQ9201S_PKGDIR = $(BR2_EXTERNAL_HAOS_PATH)/package/wq9201s

define WQ9201S_INSTALL_FILES
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/firmware
	$(INSTALL) -m 0644 $(@D)/wq9201s-wifi-bt-dkms/firmwares/*.bin \
		$(@D)/wq9201s-wifi-bt-dkms/configs/wq_wlan_settings.ini \
		$(TARGET_DIR)/usr/lib/firmware/
	$(INSTALL) -D -m 0644 $(WQ9201S_PKGDIR)/90-wq9201s.rules \
		$(TARGET_DIR)/usr/lib/udev/rules.d/90-wq9201s.rules
	$(INSTALL) -D -m 0644 $(WQ9201S_PKGDIR)/modprobe.conf \
		$(TARGET_DIR)/usr/lib/modprobe.d/wq9201s.conf
	$(INSTALL) -D -m 0644 $(WQ9201S_PKGDIR)/wq9201s-bluetooth.service \
		$(TARGET_DIR)/usr/lib/systemd/system/wq9201s-bluetooth.service
endef
WQ9201S_POST_INSTALL_TARGET_HOOKS += WQ9201S_INSTALL_FILES

$(eval $(kernel-module))
$(eval $(generic-package))
