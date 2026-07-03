#!/bin/bash
set +e

mkdir -p /logs/verifier

pytest /tests/test_outputs.py -rA
status=$?

if [ "$status" -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
  passed=1
  failed=0
  test_status="passed"
else
  echo 0 > /logs/verifier/reward.txt
  passed=0
  failed=1
  test_status="failed"
fi

cat > /logs/verifier/ctrf.json <<EOF
{
  "results": {
    "tool": {
      "name": "pytest"
    },
    "summary": {
      "tests": 1,
      "passed": $passed,
      "failed": $failed,
      "pending": 0,
      "skipped": 0,
      "other": 0
    },
    "tests": [
      {
        "name": "test_outputs",
        "status": "$test_status"
      }
    ]
  }
}
EOF

exit 0
