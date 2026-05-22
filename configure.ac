dnl Copyright (C) 2000 Nelson H. F. Beebe
dnl See the file ndiff.sin for a full copyright notice.
dnl
dnl Process this file with autoconf to produce a configure script.
AC_INIT([ndiff], [2.02], [beebe@math.utah.edu])
AC_CONFIG_AUX_DIR([build-aux])
AM_INIT_AUTOMAKE([ foreign subdir-objects silent-rules color-tests parallel-tests ])
AC_CONFIG_SRCDIR([src/ndiff.c])

AC_CONFIG_HEADERS([config.h])

dnl Checks for package options.
AC_ARG_WITH(gmp,
	[  --with-gmp              use GNU multiple-precision floating-point library],
	[fp_package=gmp])

AC_ARG_WITH(double,
	[  --with-double           use double floating-point precision],
	[fp_package=dbl])

AC_ARG_WITH(long-double,
	[  --with-long-double      use long double floating-point precision],
	[fp_package=ldb])

dnl Checks for compiler
AC_PROG_CC

AC_PROG_RANLIB

dnl Checks for support programs
AC_PROG_AWK
AC_PROG_GREP
AC_PROG_EGREP
AC_PROG_SED
AC_PROG_LN_S
AC_PROG_MKDIR_P

AC_CHECK_PROGS(MAN2HTML, man2html)
AM_CONDITIONAL([HAVE_MAN2HTML], [test -n "$MAN2HTML"])

AC_CHECK_PROGS(DISTILL, [ps2pdf])
AM_CONDITIONAL([HAVE_DISTILL], [test -n "$DISTILL"])

AC_CHECK_PROGS(DITROFF, [ditroff groff])
AM_CONDITIONAL([HAVE_DITROFF], [test -n "$DITROFF"])

AC_CHECK_PROGS(NROFF, [nroff groff])
AM_CONDITIONAL([HAVE_NROFF], [test -n "$NROFF"])

dnl Checks for header files.
AC_CHECK_HEADERS(ctype.h limits.h stddef.h stdio.h stdlib.h string.h)

dnl Checks for typedefs, structures, and compiler characteristics.
AC_TYPE_SIZE_T

if test -z "$fp_package"
then
    AC_CACHE_CHECK([GNU multiple-precision library (gmp)],ac_cv_have_gmp,
            OLDCFLAGS="$CFLAGS"
            OLDLIBS=$LIBS
            if test "x$prefix" != xNONE
            then
                    CFLAGS="$CFLAGS -I$prefix/include"
                    LIBS="$LIBS -L$prefix/lib -lgmp"
            else
                    CFLAGS="$CFLAGS -I$ac_default_prefix/include"
                    LIBS="$LIBS -L$ac_default_prefix/lib -lgmp"
            fi
            AC_LINK_IFELSE([AC_LANG_PROGRAM([[#include <gmp.h>]], [[mpf_t x; mpf_init(x);]])],[ac_cv_have_gmp=yes],[ac_cv_have_gmp=no])
            if test "$ac_cv_have_gmp" = "yes"
            then
                    ac_cv_type_long_double_wider=no
                    AC_DEFINE(HAVE_GMP)
                    fp_package=gmp
            else
                    CFLAGS=$OLDCFLAGS
                    LIBS=$OLDLIBS
            fi
    )

    AC_TYPE_LONG_DOUBLE_WIDER
    if test $ac_cv_type_long_double_wider = yes; then
      AC_DEFINE([HAVE_LONG_DOUBLE],[1],[Define to 1 if the type 'long double' works and has more range or precision than 'double'.])
    fi
  
    if test "$ac_cv_have_gmp" = "no"
    then
            AC_MSG_CHECKING(for long double)
            AC_RUN_IFELSE([AC_LANG_SOURCE([[
                    #include "confdefs.h"
                    int main() 
                    {
                        /* The Stardent Vistra knows sizeof(long double), but does not support it.  */
                        long double foo = 0.0;
                        /* On Ultrix 4.3 cc, long double is 4 and double is 8.  */
                        return (sizeof(long double) <= sizeof(double)); 
                    }
                ]])],[ac_cv_type_long_double_wider=yes],[ac_cv_type_long_double_wider=no
            ],[])
            if test $ac_cv_type_long_double_wider = yes
            then
                fp_package=ldb
            fi
            AC_MSG_RESULT($ac_cv_type_long_double_wider)
    fi

elif test $fp_package = gmp
then
	AC_DEFINE([HAVE_GMP],1,[define if GMP is available)])
fi

if test -z "$fp_package"
then
	fp_package=dbl
elif test "$fp_package" = "gmp"
then
	LIBS="$LIBS -lgmp"
elif test "$fp_package" = "ldb"
then
    AC_MSG_CHECKING([if long double has 80 bits of precision (x87)])
    AC_RUN_IFELSE([AC_LANG_SOURCE([[
        #include <float.h>
        int main() {
            return (LDBL_MANT_DIG == 64) ? 0 : 1;
        }
    ]])],[
        fp_package=ldb80
        AC_MSG_RESULT([yes])
    ],[
        AC_MSG_RESULT([no])
    ],[
        fp_package=ldb
        AC_MSG_RESULT([cross-compiling, assuming 128-bit])
    ])
    AC_DEFINE(HAVE_LONG_DOUBLE)
fi

CHECKOKAY=okay-$fp_package
AC_SUBST(CHECKOKAY)

AC_CONFIG_FILES([Makefile], [chmod 444 Makefile])
AC_CONFIG_FILES([src/ndiff.sh:src/ndiff.sin], [chmod 555 src/ndiff.sh])
AC_OUTPUT
