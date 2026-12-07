#!/bin/bash
# Harbor adapter: preserve upstream tests, and always record a reward on exit.
set -u
export TEST_DIR=/tests
mkdir -p /logs/verifier
rm -f /logs/verifier/junit.xml
echo 0 > /logs/verifier/reward.txt
finish() {
    status=$?
    trap - EXIT
    if [ "$status" -eq 0 ]; then
        echo 1 > /logs/verifier/reward.txt
    else
        echo 0 > /logs/verifier/reward.txt
    fi
    exit "$status"
}
trap finish EXIT
set +e
bash /tests/upstream-run-tests.sh > /logs/verifier/upstream-test.log 2>&1
status=$?
cat /logs/verifier/upstream-test.log
exit "$status"
