This is an unofficial flatpak build of the [OnlyKey-App](https://github.com/trustcrypto/OnlyKey-App).

## Table of Contents

- [Background](#background)
- [Install](#install)
- [Usage](#usage)
- [Updating](#updating)
- [Outstanding Issues](#outstanding-issues)
- [License](#license)

## Background

I was keen to get a flatpak for the Onlykey App and it's an outstanding issue on
the app's repo: [#105](https://github.com/trustcrypto/OnlyKey-App/issues/105)

## Install

Prerequistes:

- flatpak-builder
- Base runtime, SDK and node extension from flathub:

```bash
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install org.freedesktop.Sdk//26.08 \
                org.freedesktop.Sdk.Extension.node22//26.08 \
                org.freedesktop.Platform//26.08 \
                org.electronjs.Electron2.BaseApp//26.08
```

Steps:

- Checkout this repo at the desired tag for the version of OnlyKey-App you want
  to run, e.g. v5.5.0+1 for OnlyKey-App v5.5.0. The `+N` suffix allow us to
  give this repo it own version number but still tie it to OnlyKey's version.
  v6.0.0 builds OnlyKey-App v6.0.0.

- Run:

```bash
flatpak-builder --install --user --force-clean build io.onlykey.OnlyKey-App.yaml
```

You might see this:

```bash
Failed to download sources: module onlykey-app: Transferred a partial file
```

Just re-run the command, it's some kind of rate-limit on downloading
dependencies for the build I think. Each time you run a build we use a cache
so you won't have to re-download things that were already successfully obtained.

## Usage

The OnlyKey-App should be installed on your system and available as a desktop
app with icon. You can also run it from the command line with:

```bash
flatpak run io.onlykey.OnlyKey-App
```

Note you still need to follow the other Linux install instructions to get your
device working in full: [Using OnlyKey with
Linux](https://docs.onlykey.io/linux.html). In particular make sure you have
setup the UDEV rule.

## Updating

These instructions are for updating the version of OnlyKey-App in the flatpak
built by this repo.

Prerequisites:

- Node and npm

- `flatpak-node-generator` from [flatpak-builder-tools/node](https://github.com/flatpak/flatpak-builder-tools/tree/master/node).

  Install it with pipx:
  `pipx install git+https://github.com/flatpak/flatpak-builder-tools.git#subdirectory=node`

- Before you start make a note of what version of OnlyKey-App you're building
  and what version of NWJS it uses by looking in
  [package.json](https://github.com/trustcrypto/OnlyKey-App/blob/master/package.json)
  at the `nw` dependency.

Steps:

- Checkout [trustcrypto/OnlyKey-App](https://github.com/trustcrypto/OnlyKey-App/)
  at the tag for the new version and run:

  ```bash
  flatpak-node-generator --node-sdk-extension org.freedesktop.Sdk.Extension.node22//26.08 \
    npm package-lock.json
  ```

  Copy the resulting `generated-sources.json` into this repo.

- In `io.onlykey.OnlyKey-App.yaml` update the OnlyKey-App commit, and
  the NWJS archive url and sha256 if the `nw` version changed. Checksums are in
  `https://dl.nwjs.io/vX.Y.Z/SHASUMS256.txt`.

- Add a release entry to `io.onlykey.OnlyKey-App.metainfo.xml`.

- Now run the steps from the "Install" section above and hope for a successful
  build.

- Test the app.

- Update the CHANGELOG and commit your changes and tag with the version of
  OnlyKey-App and a numbered suffix for our own versioning e.g. v5.5.0+1.

  ```bash
  git tag v5.5.0+1
  git push
  git push --tags
  ```

  Make a release on GitHub's website.

## Outstanding Issues

- NWJS only publishes x86_64 builds for Linux so the flatpak is x86_64 only.
- The udev rule can't be installed from inside a flatpak, it has to be set up on
  the host (a copy is shipped in `/app/share/onlykey`).
- The source is pinned to a commit on OnlyKey-App master rather than the v6.0.0
  tag. The tag predates the Flatpak aware updater and the Post-Quantum Vault
  rename. Move it back to a tag once there is one that has them.
- `setup-account-count.patch` fixes the account count in guided setup. Drop it
  once it is fixed upstream.
- NWJS 0.104.1 starts on X11 even in a Wayland session, so the launcher passes
  `--ozone-platform=wayland` when `WAYLAND_DISPLAY` is set.

## License

In accordance with the OnlyKey-App
[license](https://github.com/trustcrypto/OnlyKey-App/blob/master/LICENSE.txt) we
state that:

- OnlyKey-App's code is Copyright (c) 2017, CryptoTrust LLC.
- Flatpaks built with this repo includes software developed by the OnlyKey
  Project [http://www.crp.to/ok](http://www.crp.to/ok).
- We retain and reproduce their copyright notice, conditions and disclaimer
  below:

```text
Copyright (c) 2017, CryptoTrust LLC.
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

1. Redistributions of source code must retain the above copyright
   notice, this list of conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright
   notice, this list of conditions and the following disclaimer in the
   documentation and/or other materials provided with the distribution.
3. All advertising materials mentioning features or use of this software
   must display the following acknowledgment:
   "This product includes software developed by the OnlyKey Project
   (http://www.crp.to/ok)"
4. The names "OnlyKey" and "OnlyKey Project" must not be used to endorse
   or promote products derived from this software without prior written
   permission. For written permission, please contact admin@crp.to.
5. Products derived from this software may not be called "OnlyKey" nor
   may "OnlyKey" appear in their names without prior written permission
   of the OnlyKey Project.
6. Redistributions of any form whatsoever must retain the following
   acknowledgment:
   "This product includes software developed by the OnlyKey Project
   (http://www.crp.to/ok)"

THIS SOFTWARE IS PROVIDED BY THE OnlyKey PROJECT ``AS IS'' AND ANY
EXPRESSED OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
PURPOSE ARE DISCLAIMED.  IN NO EVENT SHALL THE OnlyKey PROJECT OR ITS
CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR
PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```
