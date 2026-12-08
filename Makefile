# Static WebUI: no compilation required.
.DEFAULT_GOAL := all
.PHONY: all clean distclean debclean deb
all:
	@:

clean:
	@:

distclean: clean debclean

debclean:
	sh debian/clean-generated.sh

deb:
	dpkg-buildpackage -b -us -uc
	sh debian/clean-generated.sh
