# Initialize variables for inclusion
bin_PROGRAMS =
noinst_LIBRARIES =
nodist_bin_SCRIPTS =
dist_ndiffdata_DATA =
man_MANS =
EXTRA_DIST = build-aux
CLEANFILES =

# Modern Automake flags
ACLOCAL_AMFLAGS = -I m4 --install

AM_CPPFLAGS = -I$(top_builddir) -I$(top_srcdir)/regexp -I$(top_srcdir)/src

# Include fragments
include regexp/Makefile.am
include src/Makefile.am
include doc/Makefile.am
include tests/Makefile.am

# Global cleaning
clean-local: clean-tests
	-rm -f *.dw *.i *.ser *.tmp
