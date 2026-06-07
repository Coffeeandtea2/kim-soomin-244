#!/bin/sh
# Homework 2: sum two lines of numbers and report whether the sums are equal.
#
# sum() sums all of its arguments (any count). If any argument is not a number
# the running expr fails, and the function returns 0. All error messages from
# expr are sent to /dev/null. A sum of 0 (valid) and a 0 produced by an error
# are treated the same, so such results compare as "Equal".

# Send every error message to /dev/null for the whole script.
exec 2>/dev/null

sum() {
    s=0
    for n in "$@"; do
        s=`expr "$s" + "$n"`
        # expr exit status: 0 -> result non-zero/non-null, 1 -> result null or 0,
        # 2/3 -> syntax/usage error (e.g. a non-number argument).
        if [ $? -ge 2 ]; then
            echo 0
            return
        fi
    done
    echo "$s"
}

read line1
read line2

sum1=`sum $line1`
sum2=`sum $line2`

if [ "$sum1" = "$sum2" ]; then
    echo "Equal"
else
    echo "Not equal"
fi
