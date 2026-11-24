#!/bin/bash

set -e

source dev-container-features-test-lib

check "ngrok is installed" ngrok version
check "ngrok config is valid" ngrok config check
check "ngrok authtoken is configured" grep -q "test-dummy-token-12345" "${HOME}/.config/ngrok/ngrok.yml"

reportResults
