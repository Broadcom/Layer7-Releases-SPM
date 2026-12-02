# Layer7 Mobile SDK for iOS

This repository distributes the Layer7 Mobile SDK for iOS as prebuilt XCFrameworks for Swift Package Manager. Version 2.7.0 requires iOS 15 or later. The XCFrameworks support iOS devices and the iOS Simulator.

## Install with Xcode

1. Choose **File → Add Package Dependencies**.
2. Enter `https://github.com/Broadcom/Layer7-Releases-SPM.git`.
3. Select **Exact Version** and enter `2.7.0`.
4. Add `MASFoundation` to your app target. Add `MASStorage`, `MASProximity`, and `MASUI` as needed. If you use `MASUI`, also add `MASProximity`.

## Install from a Swift package

Add the package to your manifest's `dependencies`:

```swift
.package(url: "https://github.com/Broadcom/Layer7-Releases-SPM.git", exact: "2.7.0")
```

Add the products you use to your target's dependencies. For example:

```swift
.product(name: "MASFoundation", package: "Layer7-Releases-SPM"),
.product(name: "MASStorage", package: "Layer7-Releases-SPM")
```

## Release assets

The [GitHub release](https://github.com/Broadcom/Layer7-Releases-SPM/releases/tag/2.7.0) hosts one archive per XCFramework. Swift Package Manager verifies each downloaded archive against the checksum in `Package.swift`.

## Prepare a release

Put the signed `MASFoundation.xcframework.zip`, `MASStorage.xcframework.zip`, `MASProximity.xcframework.zip`, and `MASUI.xcframework.zip` files in one directory. Each ZIP must contain its matching XCFramework at the root. Run this command on macOS to validate the assets and render `Package.swift`.

```sh
./scripts/publish-spm-release.sh 2.7.0 /path/to/assets --dry-run
```

To publish from `main`, use the same command without `--dry-run` and authenticate Git and GitHub CLI with write access to this repository. The script uses the version as the Git tag and the release download URL segment.

For a GitHub Actions release, upload the four ZIPs at the root of one Actions artifact in your packaging workflow. On `main`, dispatch **Release Swift package** with the version, the packaging workflow run ID, and the artifact name. For an artifact in another repository, supply its `owner/repo` and configure the `RELEASE_ARTIFACT_TOKEN` secret with Actions read access there. The workflow defaults to a dry run. Set `dry_run` to false when ready to publish.

## License

The MIT License (MIT)

Copyright (c) 2019 Broadcom. All Rights Reserved.
The term "Broadcom" refers to Broadcom Inc. and/or its subsidiaries.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
