PREFIX ?= /usr/share/alsa
WIREPLUMBER ?= /usr/share/wireplumber

# The whole tree is the system UCM: upstream alsa-ucm-conf (the base this fork
# is rebased on), the compat pins (compat/), and the Libre Computer profiles.
install:
	mkdir -p $(DESTDIR)$(PREFIX)/init $(DESTDIR)$(PREFIX)/ucm $(DESTDIR)$(PREFIX)/ucm2
	cp -r init/* $(DESTDIR)$(PREFIX)/init/
	cp -r ucm/* $(DESTDIR)$(PREFIX)/ucm/
	cp -r ucm2/* $(DESTDIR)$(PREFIX)/ucm2/
	# as Debian's alsa-ucm-conf packaging does: no VCS placeholder, no exec bits
	rm -f $(DESTDIR)$(PREFIX)/ucm2/conf.virt.d/.gitignore
	find $(DESTDIR)$(PREFIX)/ucm $(DESTDIR)$(PREFIX)/ucm2 -type f -exec chmod 0644 {} +
	# the rule the profiles need beside them (WirePlumber 0.5 and later, as Debian 13 has)
	install -D -m 0644 wireplumber/60-libre-computer-hdmi.conf \
		$(DESTDIR)$(WIREPLUMBER)/wireplumber.conf.d/60-libre-computer-hdmi.conf
