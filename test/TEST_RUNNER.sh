#!/usr/bin/env bash

export FPM_USING_RUNNER=1

BINARY_PATH="$1"
shift

"$BINARY_PATH"

EXIT_CODE=$?

# EXIT CODE 62 - TEST FAILED (Ref. 1962 Mariner 1 Myth)
if [[ $EXIT_CODE -eq 62 ]]; then
  "./test/TEST_KILL.sh"
  exit "$EXIT_CODE"
fi

unset FPM_USING_RUNNER
