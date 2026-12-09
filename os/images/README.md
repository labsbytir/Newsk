# Newsk OS image flavors

Newsk is a custom Wolfi-based OS flavor for tir labs appliances.
Base: `wolfi-base` + `ca-certificates-bundle`, re-signed under the Newsk key.

- `newsk.rsa.pub` — distro signing key (public). Private `newsk.rsa` never leaves the build host.
- `base.yaml` — apko config for the `newsk` base image.
- `edge.yaml`, `lite.yaml`, `full.yaml` — appliance flavors built from the NewskOS packages.
- `full/`, `full-assets/` — desktop files and theme assets for the Full flavor.

Run apko from `os/` so the relative keyring paths (`melange.rsa.pub`) resolve. Build the base image:

```sh
apko build images/base.yaml newsk:latest newsk-base.tar \
  --arch x86_64,aarch64
```

The base image is published to `ghcr.io/labsbytir/newsk` by
`.github/workflows/build-base.yml` on `base-v*` tags.
