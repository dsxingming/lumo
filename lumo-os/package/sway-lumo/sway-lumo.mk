################################################################################
#
# sway-lumo - sway compositor built without systemd
#
################################################################################

SWAY_LUMO_VERSION = 1.11
SWAY_LUMO_SITE = https://github.com/swaywm/sway/releases/download/$(SWAY_LUMO_VERSION)
# Buildroot derives the tarball name from the package name; the upstream
# release is still called sway-<version>.tar.gz, so override it explicitly.
SWAY_LUMO_SOURCE = sway-$(SWAY_LUMO_VERSION).tar.gz
SWAY_LUMO_LICENSE = MIT
SWAY_LUMO_LICENSE_FILES = LICENSE
SWAY_LUMO_DEPENDENCIES = host-pkgconf wlroots json-c pcre2 cairo pango

# No sd-bus: upstream only needs libsystemd/libelogind for the swaybar tray.
# With -Dtray=disabled meson resolves the dependency as "not found" and
# compiles the tray out, so no systemd/elogind is required at all.
SWAY_LUMO_CONF_OPTS = \
	-Dwerror=false \
	-Dzsh-completions=false \
	-Dfish-completions=false \
	-Dbash-completions=false \
	-Dman-pages=disabled \
	-Dtray=disabled \
	-Dgdk-pixbuf=disabled \
	-Ddefault-wallpaper=false

ifeq ($(BR2_PACKAGE_SWAY_LUMO_SWAYBAR),y)
SWAY_LUMO_CONF_OPTS += -Dswaybar=true
else
SWAY_LUMO_CONF_OPTS += -Dswaybar=false
endif

ifeq ($(BR2_PACKAGE_SWAY_LUMO_SWAYNAG),y)
SWAY_LUMO_CONF_OPTS += -Dswaynag=true
else
SWAY_LUMO_CONF_OPTS += -Dswaynag=false
endif

$(eval $(meson-package))
