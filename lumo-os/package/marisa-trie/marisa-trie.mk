################################################################################
#
# marisa-trie
#
################################################################################

MARISA_TRIE_VERSION = 0.2.6
MARISA_TRIE_SITE = https://github.com/s-yata/marisa-trie/archive/refs/tags
MARISA_TRIE_SOURCE = v$(MARISA_TRIE_VERSION).tar.gz
MARISA_TRIE_LICENSE = BSD-2-Clause or LGPL-2.1+
MARISA_TRIE_LICENSE_FILES = COPYING.md
MARISA_TRIE_INSTALL_STAGING = YES
MARISA_TRIE_AUTORECONF = YES
MARISA_TRIE_CONF_OPTS = --disable-static

$(eval $(autotools-package))
