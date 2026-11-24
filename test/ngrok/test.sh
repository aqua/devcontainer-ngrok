#!/bin/bash

set -e

# Optional: Import test library bundled with the devcontainer CLI
source dev-container-features-test-lib

# Feature-specific tests
check "ngrok is installed" ngrok version
check "ngrok help works" sh -c 'ngrok help 2>&1 | grep -i "ngrok"'

# Report result
reportResults
