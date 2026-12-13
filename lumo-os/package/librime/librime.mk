################################################################################
#
# librime - Rime input method engine
#
################################################################################

LIBRIME_VERSION = 1.16.1
LIBRIME_SITE = https://github.com/rime/librime/archive/refs/tags
LIBRIME_SOURCE = $(LIBRIME_VERSION).tar.gz
LIBRIME_LICENSE = BSD-3-Clause
LIBRIME_LICENSE_FILES = LICENSE
LIBRIME_INSTALL_STAGING = YES
# librime globs its plugins/ directory; with an in-source build CMake's own
# "CMakeFiles" directory shows up there and is treated as a plugin. Build out
# of source instead.
LIBRIME_SUPPORTS_IN_SOURCE_BUILD = NO
LIBRIME_DEPENDENCIES = \
	boost \
	glog \
	leveldb \
	marisa-trie \
	opencc \
	yaml-cpp \
	host-pkgconf

LIBRIME_CONF_OPTS = \
	-DBUILD_TEST=OFF \
	-DBUILD_SAMPLE=OFF \
	-DBUILD_SHARED_LIBS=ON \
	-DBUILD_MERGED_PLUGINS=ON \
	-DENABLE_LOGGING=ON

$(eval $(cmake-package))

