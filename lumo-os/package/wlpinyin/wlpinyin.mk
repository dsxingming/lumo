################################################################################
#
# wlpinyin - Chinese pinyin input method for Wayland
#
################################################################################

# No tagged release upstream; pin a commit for reproducibility.
WLPINYIN_VERSION = 648be60f6af46f644a703872a9eb84e1d228f873
WLPINYIN_SITE = https://github.com/xhebox/wlpinyin.git
WLPINYIN_SITE_METHOD = git
WLPINYIN_LICENSE = MIT
WLPINYIN_LICENSE_FILES = LICENSE
WLPINYIN_DEPENDENCIES = \
	librime \
	wayland \
	wayland-protocols \
	libxkbcommon \
	cairo \
	pango \
	libglib2 \
	host-pkgconf \
	host-wayland

# popup= enables the cairo/pango candidate window, drawn on the
# compositor-provided zwp_input_popup_surface_v2.
WLPINYIN_CONF_OPTS = -Dpopup=enabled

$(eval $(meson-package))
