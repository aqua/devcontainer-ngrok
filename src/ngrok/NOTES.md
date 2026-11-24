# Authtoken Security Note

Passing `authtoken` as a feature option writes the token into the built
container image layer. Avoid hardcoding real tokens in committed
`devcontainer.json` files or pushing images built with this option set.
