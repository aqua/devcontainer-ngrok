#!/bin/bash

set -e

source dev-container-features-test-lib

/bin/bash "$(dirname "$0")/test.sh"

reportResults
