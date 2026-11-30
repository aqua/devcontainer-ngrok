# Devcontainer feature for ngrok

Installs the Linux [ngrok](https://ngrok.com/) agent from ngrok's official APT
repository, with optional authtoken configuration.

## Example Usage

```json
"features": {
    "ghcr.io/aqua/devcontainer-ngrok/ngrok:1": {
        "authtoken": "optional"
    }
}
```
