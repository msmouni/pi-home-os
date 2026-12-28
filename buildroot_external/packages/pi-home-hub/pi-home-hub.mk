################################################################################
# pi-home-hub.mk - Buildroot package for the Pi-Home hub
################################################################################

PI_HOME_HUB_VERSION = main
PI_HOME_HUB_SITE = https://github.com/msmouni/pi-home-hub.git
PI_HOME_HUB_SITE_METHOD = git

# Used when building from a local checkout, see buildroot/local.mk
PI_HOME_HUB_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS = --exclude target

# Built with the cargo of the host, but linked with Buildroot's toolchain: the C library of the
# host's cross-compiler may be newer than the one of the target
define PI_HOME_HUB_BUILD_CMDS
	cd $(@D) && \
	CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER="$(TARGET_CC)" \
	cargo build --locked --target aarch64-unknown-linux-gnu --release
endef

define PI_HOME_HUB_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 \
		$(@D)/target/aarch64-unknown-linux-gnu/release/pi-home-hub \
		$(TARGET_DIR)/usr/bin/pi-home-hub
endef

$(eval $(generic-package))
