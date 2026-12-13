################################################################################
#
# fuzzel - Wayland application launcher
#
################################################################################

FUZZEL_VERSION = 1.11.0
FUZZEL_SITE = https://codeberg.org/dnkl/fuzzel/archive
FUZZEL_SOURCE = $(FUZZEL_VERSION).tar.gz
FUZZEL_LICENSE = MIT
FUZZEL_LICENSE_FILES = LICENSE
FUZZEL_DEPENDENCIES = \
	host-pkgconf \
	wayland \
	wayland-protocols \
	libxkbcommon \
	fcft \
	tllist \
	pixman \
	fontconfig

# Icons are not shipped in our image, keep the dependency set minimal.
# png-backend / svg-backend are combo options, enable-cairo is a feature.
FUZZEL_CONF_OPTS = \
	-Denable-cairo=disabled \
	-Dpng-backend=none \
	-Dsvg-backend=none

# The man pages are built with scdoc, which we do not ship; drop that subdir
# instead of pulling in another host tool just for documentation.
define FUZZEL_SKIP_MANPAGES
	$(SED) "/^subdir('doc')/d" $(@D)/meson.build
endef
FUZZEL_POST_PATCH_HOOKS += FUZZEL_SKIP_MANPAGES

$(eval $(meson-package))
