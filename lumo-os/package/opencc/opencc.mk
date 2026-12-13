################################################################################
#
# opencc - Open Chinese Convert
#
################################################################################

OPENCC_VERSION = 1.1.9
OPENCC_SITE = https://github.com/BYVoid/OpenCC/archive/refs/tags
OPENCC_SOURCE = ver.$(OPENCC_VERSION).tar.gz
OPENCC_LICENSE = Apache-2.0
OPENCC_LICENSE_FILES = LICENSE
OPENCC_INSTALL_STAGING = YES

# The target build compiles its dictionaries by invoking `opencc_dict`
# through PATH, but the target binary cannot run during a cross build.
# A static host build of the same tools fixes that.
OPENCC_DEPENDENCIES = marisa-trie host-opencc

OPENCC_CONF_OPTS = \
	-DBUILD_DOCUMENTATION=OFF \
	-DBUILD_SHARED_LIBS=ON \
	-DUSE_SYSTEM_MARISA=ON \
	-DENABLE_GTEST=OFF \
	-DENABLE_BENCHMARK=OFF

# Host variant: static and self-contained (uses OpenCC's bundled marisa).
HOST_OPENCC_CONF_OPTS = \
	-DBUILD_DOCUMENTATION=OFF \
	-DBUILD_SHARED_LIBS=OFF \
	-DUSE_SYSTEM_MARISA=OFF \
	-DENABLE_GTEST=OFF \
	-DENABLE_BENCHMARK=OFF

$(eval $(cmake-package))
$(eval $(host-cmake-package))
