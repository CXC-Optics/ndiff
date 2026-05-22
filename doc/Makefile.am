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
	$(MAN2HTML) $(MAN2HTMLFLAGS) $< > %D%/ndiff.tmp
	$(%C%_SEDCMD) < %D%/ndiff.tmp > $@
	-rm %D%/ndiff.tmp

%D%/ndiff.man: %D%/ndiff.man.in
	$(%C%_SEDCMD) < $< > $@

%D%/ndiff.ps: %D%/ndiff.man
	$(%C%_SEDCMD) $< | $(DITROFF) -Tps -man - > $@

%D%/ndiff.pdf: %D%/ndiff.ps
	$(DISTILL) $< $@

%D%/ndiff.txt: %D%/ndiff.man
	$(%C%_SEDCMD) $< | $(NROFF) -man - | col -b | expand > $@

EXTRA_DIST +=					\
	$(%C%_DOCFILES)				\
	%D%/ndiff.man				\
	%D%/ndiff.man.in			\
	%D%/ndiff.sok				\
	%D%/README.AWK				\
	%D%/README.QUAD
