man_MANS += %D%/ndiff.man
%C%_DOCFILES = %D%/ndiff.html %D%/ndiff.pdf %D%/ndiff.ps %D%/ndiff.txt

html: %D%/ndiff.html
pdf: %D%/ndiff.pdf
ps: %D%/ndiff.ps
txt: %D%/ndiff.txt
docs: $(%C%_DOCFILES)

%C%_SEDCMD = $(SED) -e "s%AWK=.*$$%AWK=$(AWK)%"			\
                -e "s%LIBDIR=/.*$$%LIBDIR=$(ndiffdatadir)%"	\
                -e "s%\@LIBDIR\@%$(ndiffdatadir)%g"		\
                -e "s%\@BINDIR\@%$(bindir)%g"			\
                -e "s%\@VERSION\@%$(VERSION)%g"			\
                -e "s%^\#! /bin/sh%\#! $(SHELL)%"

if HAVE_MAN2HTML
%D%/ndiff.html: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(MAN2HTML) $(MAN2HTMLFLAGS) %D%/ndiff.man > %D%/ndiff.tmp
	$(%C%_SEDCMD) < %D%/ndiff.tmp > $@
	-rm %D%/ndiff.tmp
else
%D%/ndiff.html:
	@echo "Error: man2html is required to build HTML documentation, but it was not found."
	@exit 1
endif

%D%/ndiff.man: %D%/ndiff.man.in
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) < $(srcdir)/%D%/ndiff.man.in > $@

if HAVE_DITROFF
%D%/ndiff.ps: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) %D%/ndiff.man | $(DITROFF) -Tps -man - > $@
else
%D%/ndiff.ps:
	@echo "Error: ditroff or groff is required to build PS documentation, but neither was found."
	@exit 1
endif

if HAVE_DISTILL
%D%/ndiff.pdf: %D%/ndiff.ps
	$(MKDIR_P) $(@D)
	$(DISTILL) %D%/ndiff.ps $@
else
%D%/ndiff.pdf:
	@echo "Error: ps2pdf (DISTILL) is required to build PDF documentation, but it was not found."
	@exit 1
endif

if HAVE_NROFF
%D%/ndiff.txt: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) %D%/ndiff.man | $(NROFF) -man - | col -b | expand > $@
else
%D%/ndiff.txt:
	@echo "Error: nroff or groff is required to build TXT documentation, but neither was found."
	@exit 1
endif

EXTRA_DIST +=                                   \
        $(%C%_DOCFILES)                         \
        %D%/ndiff.man                           \
        %D%/ndiff.man.in                        \
        %D%/ndiff.sok                           \
        %D%/README.AWK                          \
        %D%/README.QUAD
