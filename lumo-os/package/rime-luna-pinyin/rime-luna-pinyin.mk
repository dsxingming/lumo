################################################################################
#
# rime-luna-pinyin - Mandarin pinyin schemas/dictionary for Rime
#
################################################################################

RIME_LUNA_PINYIN_VERSION = 84685a7e7793e43278ca29368977b79d74d37a03
RIME_LUNA_PINYIN_SITE = https://github.com/rime/rime-luna-pinyin.git
RIME_LUNA_PINYIN_SITE_METHOD = git
# The schemas and the dictionary carry their own (mixed) terms; the
# packaging itself is trivial.
RIME_LUNA_PINYIN_LICENSE = LGPL-3.0+ or CC-BY-4.0 (dictionary)
RIME_LUNA_PINYIN_LICENSE_FILES = LICENSE
RIME_LUNA_PINYIN_DEPENDENCIES = librime

define RIME_LUNA_PINYIN_INSTALL_TARGET_CMDS
	mkdir -p $(TARGET_DIR)/usr/share/lumo/rime
	cp -a $(@D)/luna_pinyin*.yaml $(TARGET_DIR)/usr/share/lumo/rime/
	cp -a $(@D)/pinyin.yaml $(TARGET_DIR)/usr/share/lumo/rime/
endef

$(eval $(generic-package))
