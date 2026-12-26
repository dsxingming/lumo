################################################################################
#
# rime-essay - preset vocabulary for Rime's language model
#
################################################################################

RIME_ESSAY_VERSION = 231c194e114d0cdd33cb8efb436d31faac55b8bc
RIME_ESSAY_SITE = https://github.com/rime/rime-essay.git
RIME_ESSAY_SITE_METHOD = git
RIME_ESSAY_LICENSE = LGPL-3.0
RIME_ESSAY_LICENSE_FILES = LICENSE

define RIME_ESSAY_INSTALL_TARGET_CMDS
	mkdir -p $(TARGET_DIR)/usr/share/lumo/rime
	cp -a $(@D)/essay.txt $(TARGET_DIR)/usr/share/lumo/rime/
endef

$(eval $(generic-package))
