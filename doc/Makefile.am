man_MANS += %D%/ndiff.man
%C%_DOCFILES = %D%/ndiff.html %D%/ndiff.pdf %D%/ndiff.ps %D%/ndiff.txt

html: %D%/ndiff.html
pdf: %D%/ndiff.pdf
ps: %D%/ndiff.ps
txt: %D%/ndiff.txt
docs: $(%C%_DOCFILES)

%C%_SEDCMD = $(SED) -e "s%AWK=.*$$%AWK=$(AWK)%" \
                -e "s%LIBDIR=/.*$$%LIBDIR=$(ndiffdatadir)%" \
                -e "s%\@LIBDIR\@%$(ndiffdatadir)%g" \
                -e "s%\@BINDIR\@%$(bindir)%g" \
                -e "s%\@VERSION\@%$(VERSION)%g" \
                -e "s%^\#! /bin/sh%\#! $(SHELL)%"

%D%/ndiff.html: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(MAN2HTML) $(MAN2HTMLFLAGS) %D%/ndiff.man > %D%/ndiff.tmp
	$(%C%_SEDCMD) < %D%/ndiff.tmp > $@
	-rm %D%/ndiff.tmp

%D%/ndiff.man: %D%/ndiff.man.in
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) < $(srcdir)/%D%/ndiff.man.in > $@

%D%/ndiff.ps: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) %D%/ndiff.man | $(DITROFF) -Tps -man - > $@

%D%/ndiff.pdf: %D%/ndiff.ps
	$(MKDIR_P) $(@D)
	$(DISTILL) %D%/ndiff.ps $@

%D%/ndiff.txt: %D%/ndiff.man
	$(MKDIR_P) $(@D)
	$(%C%_SEDCMD) %D%/ndiff.man | $(NROFF) -man - | col -b | expand > $@

EXTRA_DIST +=                                   \
        $(%C%_DOCFILES)                         \
        %D%/ndiff.man                           \
        %D%/ndiff.man.in                        \
        %D%/ndiff.sok                           \
        %D%/README.AWK                          \
        %D%/README.QUAD
