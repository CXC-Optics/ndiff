TESTS = %D%/run-tests.sh
TEST_EXTENSIONS = .sh
SH_LOG_DRIVER = $(SHELL) $(top_srcdir)/build-aux/tap-driver.sh

AM_TESTS_ENVIRONMENT = \
	srcdir='$(top_srcdir)' \
	builddir='$(top_builddir)' \
	CHECKOKAY='@CHECKOKAY@' \
	VERSION='$(VERSION)' \
	DATE='$(DATE)'; \
	export srcdir builddir CHECKOKAY VERSION DATE;

# The test runner depends on the ndiff binary
%D%/run-tests.log: $(top_builddir)/src/ndiff

# Keep the directory structure in the distribution
EXTRA_DIST += \
	%D%/run-tests.sh \
	%D%/okay-dbl \
	%D%/okay-gmp \
	%D%/okay-ldb \
	$(addprefix %D%/, check001 check002 check003 check004 check005 check006 \
		check007 check008 check009 check010 check011 check012 check013 \
		check014 check015 check016 check017 check018 check019 check020 \
		check021 check022 check023 check024 check025 check026)

EXTRA_DIST += %D%/okay-dbl %D%/okay-gmp %D%/okay-ldb $(addprefix %D%/, $(%C%_check_subdirs))

.PHONY: clean-local-tests
clean-local-tests:
	rm -f %D%/*.err
	rm -f %D%/okay-dbl/*.err
	rm -f %D%/okay-dbl/*.out
	rm -f %D%/okay-gmp/*.err
	rm -f %D%/okay-gmp/*.out
	rm -f %D%/okay-ldb/*.err
	rm -f %D%/okay-ldb/*.out
