#!/bin/bash
set -e

AUTHTOKEN=${AUTHTOKEN:-""}

httpget() {
    if command -v curl >/dev/null ; then
        curl -fsSL "$@"
    elif command -v wget >/dev/null ; then
        wget -O- "$@"
    fi
}

echo "Activating feature 'ngrok'"

# The 'install.sh' entrypoint script is always executed as the root user.
export DEBIAN_FRONTEND=noninteractive

# Ensure required packages are installed
echo "Installing dependencies..."
apt-get update -y
apt-get install -y --no-install-recommends \
    apt-transport-https \
    ca-certificates \
    gnupg \
    curl

# Add ngrok GPG key
if [ ! -f /usr/share/keyrings/ngrok.gpg ] ; then
    echo "Adding ngrok GPG key..."
    mkdir -p /usr/share/keyrings
    httpget https://ngrok-agent.s3.amazonaws.com/ngrok.asc | gpg --dearmor --yes -o /usr/share/keyrings/ngrok.gpg
fi

# Add ngrok APT repository
if ! grep -qr ngrok-agent.s3.amazonaws.com /etc/apt/sources.list* ; then
  echo "Adding ngrok APT repository..."
  echo "deb [signed-by=/usr/share/keyrings/ngrok.gpg] https://ngrok-agent.s3.amazonaws.com bookworm main" | tee /etc/apt/sources.list.d/ngrok.list
fi

# Install ngrok
echo "Installing ngrok..."
apt-get update -y
apt-get install -y --no-install-recommends ngrok

# Configure optional authtoken
if [ -n "${AUTHTOKEN}" ]; then
  echo "Configuring ngrok authtoken..."
  export AUTHTOKEN
  if [ -n "${_REMOTE_USER}" ] && [ "${_REMOTE_USER}" != "root" ]; then
    TARGET_HOME="${_REMOTE_USER_HOME:-$(getent passwd "${_REMOTE_USER}" | cut -d: -f6)}"
    env -u XDG_CONFIG_HOME HOME="${TARGET_HOME}" su "${_REMOTE_USER}" -s /bin/sh -c 'ngrok config add-authtoken "$AUTHTOKEN"'
  else
    ngrok config add-authtoken "${AUTHTOKEN}"
  fi
fi

echo "ngrok installation complete!"
echo "Use 'ngrok version' to verify the installation"
