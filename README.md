
# xbps-templates

Custom Void Linux `xbps-src` templates maintained by [CatCodeLabs](https://github.com/catcodelabs).

This repository holds a mix of packages for CatCodeLabs projects and third-party software packaged or modified for personal use, synced automatically from a local `void-packages` tree via a Bash script.

## Contents

* **CatCodeLabs packages:** Tools and utilities developed under CatCodeLabs (such as `aoshell` and eventually `puyo`.).
* **Third-party packages:** Custom templates and local overrides for upstream software (such as `firebot`, `opendeck`, `obs-pwvideo`, `spout2pw`, `gpu-screen-recorder`, and more).

Each package directory includes its `template` along with any required `INSTALL`/`REMOVE` hooks, `files/`, or `patches/`.

## Usage

1. Clone this repository and copy the desired package directories into your local `void-packages/srcpkgs/`:
```sh
git clone https://github.com/catcodelabs/xbps-templates.git
cp -r xbps-templates/srcpkgs/<pkgname> /path/to/void-packages/srcpkgs/
```
2. Build and install with `xbps-src`:

```bash
cd /path/to/void-packages
./xbps-src pkg <pkgname>
sudo xbps-install --repository=hostdir/binpkgs <pkgname>

```

## Gotchas

* Templates here are maintained primarily for personal `x86_64` Void Linux setups and will occasionally lag behind upstream or carry custom overrides.
* Check each package's `template` for any extra `hostmakedepends` or `depends` that may also live in this repository.

## Licensing

Unless otherwise noted in an individual template or upstream patch, files in this repository are provided as-is for building packages with `xbps-src`. Individual packaged software remains under its respective upstream license.

## Modified Templates

These templates track upstream `void-packages` packages with major local changes:

| Package | Upstream | Local | Summary | Main Changes |
| --- | --- | --- | --- | --- |
| `alacritty` | `0.17.0_2` | `0.17.0_3` | Added `sixel` graphics support.  | Switched source/homepage to `ayosec/alacritty` (`v0.17.0-graphics.tar.gz`) for graphics support; updated `short_desc`. |
| `obs` | `32.2.2_1` | `32.2.2_4` | Enabled OBS WebSocket. Requires the `qrcodegencpp-devel` template to be present as well. |  Switched distfile to the release tarball; enabled `-DENABLE_WEBSOCKET=ON`, added `asio`, `qrcodegencpp-devel`, and `websocketpp` to `makedepends`, and dropped the `plugins/obs-websocket/CMakeLists.txt` touch in `pre_configure`. |
