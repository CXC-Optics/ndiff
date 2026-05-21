#!/bin/sh

# TAP-compliant test runner for ndiff
# Expects:
# srcdir: Path to the source directory
# builddir: Path to the build directory (where ndiff is)
# CHECKOKAY: The flavor of expected results (okay-dbl, okay-gmp, okay-ldb)

srcdir=${srcdir:-.}
builddir=${builddir:-.}
CHECKOKAY=${CHECKOKAY:-okay-dbl}

# Number of tests
num_tests=26
echo "1..$num_tests"

# Avoid globbing issues with options like -?
set -f

test_num=1
while [ $test_num -le $num_tests ]; do
    # Format test number as 001, 002, etc.
    d=$(printf "check%03d" $test_num)

    # Paths to files
    opt_file="$srcdir/tests/$d/$d.opt"
    in1_file="$srcdir/tests/$d/$d.in1"
    in2_file="$srcdir/tests/$d/$d.in2"
    expected_err="$srcdir/tests/$CHECKOKAY/$d.err"
    expected_out="$srcdir/tests/$CHECKOKAY/$d.out"

    actual_err="tests/$d.err"
    actual_out="tests/$d.out"

    # Ensure directory for actual results exists
    mkdir -p tests

    # Run ndiff
    $builddir/src/ndiff --quick --logfile "$actual_err" \
        --outfile "$actual_out" $(cat "$opt_file") "$in1_file" "$in2_file" >/dev/null 2>&1

    # Verify results
    failed=0

    # Process expected files for placeholders (@VERSION@, @DATE@)
    real_expected_err="tests/$d.exp.err"
    real_expected_out="tests/$d.exp.out"

    sed -e "s/@VERSION@/$VERSION/g" -e "s/@DATE@/$DATE/g" "$expected_err" > "$real_expected_err"
    sed -e "s/@VERSION@/$VERSION/g" -e "s/@DATE@/$DATE/g" "$expected_out" > "$real_expected_out"

    if ! cmp -s "$real_expected_err" "$actual_err"; then
        failed=1
        expected_to_show="$real_expected_err"
    else
        expected_to_show="$expected_err"
    fi

    if ! cmp -s "$real_expected_out" "$actual_out"; then
        failed=1
        out_expected_to_show="$real_expected_out"
    else
        out_expected_to_show="$expected_out"
    fi

    if [ $failed -eq 0 ]; then
        echo "ok $test_num - $d"
        rm -f "$actual_err" "$actual_out" "$real_expected_err" "$real_expected_out"
    else
        echo "not ok $test_num - $d"
        # Provide diagnostic output for TAP
        echo "# --- $d.err diff ---"
        diff -u "$expected_to_show" "$actual_err" | sed 's/^/# /'
        echo "# --- $d.out diff ---"
        diff -u "$out_expected_to_show" "$actual_out" | sed 's/^/# /'
    fi

    test_num=$((test_num + 1))
done
