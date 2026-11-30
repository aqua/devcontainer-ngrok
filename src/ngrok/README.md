
# ngrok (ngrok)

Installs the ngrok agent from its official APT repository.

## Example Usage

```json
"features": {
    "ghcr.io/aqua/devcontainer-ngrok/ngrok:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| authtoken | Optional ngrok authtoken to configure via 'ngrok config add-authtoken' | string | - |

# Authtoken Security Note

Passing `authtoken` as a feature option writes the token into the built
container image layer. Avoid hardcoding real tokens in committed
`devcontainer.json` files or pushing images built with this option set.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/aqua/devcontainer-ngrok/blob/main/src/ngrok/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
