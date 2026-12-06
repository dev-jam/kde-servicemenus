# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# kde-servicemenus - install targets
#
#   make install     install the service menus in $(SERVICEMENUDIR)
#   make uninstall   remove them
#   make check       check that every file is a service menu with
#                    [Desktop Entry], Type=Service and Actions=
#
# Variables: PREFIX (default /usr/local), DATADIR, SERVICEMENUDIR,
# DESTDIR (staged installs for packaging).

PREFIX         ?= /usr/local
DATADIR        ?= $(PREFIX)/share
SERVICEMENUDIR ?= $(DATADIR)/kio/servicemenus

INSTALL ?= install

MENUS = $(sort $(wildcard servicemenus/*.desktop))

.PHONY: all install uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(SERVICEMENUDIR)
	$(INSTALL) -m 0644 $(MENUS) $(DESTDIR)$(SERVICEMENUDIR)/

uninstall:
	rm -f $(addprefix $(DESTDIR)$(SERVICEMENUDIR)/,$(notdir $(MENUS)))

check:
	@for f in $(MENUS); do \
		grep -q '^\[Desktop Entry\]' $$f && grep -q '^Type=Service' $$f && \
		grep -q '^Actions=' $$f || { echo "not a service menu: $$f" >&2; exit 1; }; \
	done; echo "$(words $(MENUS)) service menus ok"
