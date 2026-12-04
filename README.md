# Layer7 Mobile SDK for iOS

This repository distributes the Layer7 Mobile SDK for iOS as prebuilt XCFrameworks via Swift Package Manager. The XCFrameworks support iOS devices and the iOS Simulator.

## Modules

- `MASFoundation` — Core SDK foundation module.
- `MASStorage` — Local storage module (links `sqlite3`).
- `MASProximity` — Proximity features module.
- `MASUI` — Prebuilt UI components module (requires `MASProximity`).

## Install with Xcode

1. Choose **File → Add Package Dependencies...**.
2. Enter `https://github.com/Broadcom/Layer7-Releases-SPM.git`.
3. Select **Exact Version** and enter a strict SemVer release version (for example, `2.7.0` in `MAJOR.MINOR.PATCH` format; do not include a leading `v`).
4. Add `MASFoundation` to your app target. Add `MASStorage`, `MASProximity`, and `MASUI` as needed. If you use `MASUI`, also add `MASProximity`.

## Install from a Swift package

Add the package to your manifest's dependencies using a strict SemVer version (`MAJOR.MINOR.PATCH`, for example `2.7.0`):

```swift
.package(url: "https://github.com/Broadcom/Layer7-Releases-SPM.git", exact: "VERSION")
```

Add the products you use to your target's `dependencies`. For example:

```swift
.product(name: "MASFoundation", package: "Layer7-Releases-SPM"),
.product(name: "MASStorage", package: "Layer7-Releases-SPM")
```

## Release assets

The GitHub release hosts one archive per XCFramework (`MASFoundation.xcframework.zip`, `MASStorage.xcframework.zip`, `MASProximity.xcframework.zip`, and `MASUI.xcframework.zip`). Swift Package Manager verifies each downloaded archive against the checksum in `Package.swift`.

## Prepare a release

Put the signed `MASFoundation.xcframework.zip`, `MASStorage.xcframework.zip`, `MASProximity.xcframework.zip`, and `MASUI.xcframework.zip` files in one directory. Each ZIP must contain its matching XCFramework at the root.

`VERSION` **must strictly follow Semantic Versioning (SemVer)** in `MAJOR.MINOR.PATCH` format (for example, `2.7.0`—no `v` prefix or non-SemVer label), because the release script uses `VERSION` directly as the Git tag and the release download URL segment.

Run this command on macOS to validate the assets and render `Package.swift`:

```bash
./scripts/publish-spm-release.sh VERSION /path/to/assets --dry-run
```

To publish from `main`, use the same command without `--dry-run` and authenticate Git and GitHub CLI with write access to this repository (including Broadcom SAML SSO authorization if required):

```bash
./scripts/publish-spm-release.sh VERSION /path/to/assets
```

## License

The MIT License (MIT)

Copyright (c) 2019 Broadcom. All Rights Reserved. The term "Broadcom" refers to Broadcom Inc. and/or its subsidiaries.

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.