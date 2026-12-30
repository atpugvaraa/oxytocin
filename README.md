<p align="center">
  <img src="docs/assets/oxytocin.png" alt="Oxytocin" width="620">
</p>

<p align="center">
  <b>A Swiss Army knife for tweaking and sideloading iOS apps.</b><br>
  <code>xc download · inspect · new · build · inject · deb · install</code>
</p>

<p align="center">
  <a href="package.blood"><img src="https://img.shields.io/badge/Blood-0.0.23-dc1f3a" alt="Blood 0.0.23"></a>
  <a href="Package.swift"><img src="https://img.shields.io/badge/SwiftPM-iOS%2015%2B-f05138" alt="SwiftPM for iOS 15 and later"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/atpugvaraa/oxytocin" alt="GPL-3.0"></a>
</p>

## From the App Store to your device

Oxytocin brings the whole workflow into one command-line tool, `xc`. Download an app you own, decrypt it and inspect its executable. Sign and sideload it as is, or build a Swift tweak and inject it before installation.

- **Jailed devices** — `xc install` can inject a tweak, sign the modified app with your certificate and launch it on your device in one command.
- **Jailbroken devices** — Build a tweak in Swift and package it as a `.deb` for rootless or rootful jailbreaks.

Today, `xc` coordinates external tools for parts of the app workflow. The plan is to bring app downloads, on-device decryption, signing and sideloading directly into Oxytocin so you won’t need to set up separate third-party tools.

## Writing a Swift tweak

```swift
import UIKit
import Oxytocin

@ClassHook("SomeClass", type: UIViewController.self)
class MyHook {
    @Hook("viewDidLoad")
    func viewDidLoad() {
        orig.viewDidLoad()
        target.view.backgroundColor = .systemPink
    }
}

@_cdecl("tweak_start")
public func tweakStart() {
    MyHook.activate()
}
```

Replace `SomeClass` with the Objective-C runtime name of a view controller in your app. When the view loads, `orig` calls the original implementation. Then the hook sets the background of that controller’s view to pink.

[Shook](https://github.com/ginsudev/Shook) supplies the Swift macros. The [Objective-C runtime code](swift/Hooking/hooking.m) calls `tweak_start` when the library loads.

## Install

On macOS, install Xcode with the iOS SDK and [Blood](https://blood-lang.org) 0.0.23. The command-line tool is written in Blood. Your tweaks are Swift.

```sh
git clone https://github.com/atpugvaraa/oxytocin.git
cd oxytocin
blood build oxytocin.main -o xc
export PATH="$PWD:$PATH"
cd ..
```

## Quickstart for a new tweak

```sh
xc new Blush com.example.myapp
xed Blush/Package.swift
```

The second argument is the bundle ID of the app. When prompted for the tweak’s own package ID, use something like `com.example.blush`. Enter your name and press Return to keep the suggested description and maintainer where offered.

Edit [the starter hook](#writing-a-swift-tweak) in `Blush/Sources/Blush/Blush.swift`, then run

```sh
xc build Blush
```

The first build fetches Oxytocin from `main` and compiles SwiftSyntax. The finished library is **`Blush/build/Blush.dylib`**.

## Inside a tweak package

```text
Blush/
├── Package.swift             Swift package and dynamic library target
├── Sources/Blush/Blush.swift Your hooks
├── control                   Package description, author and maintainer
├── filter.plist              Target app bundle ID
└── build/Blush.dylib         Created by xc build
```

Keep the folder and target names in sync. For example, `xc build ~/Tweaks/Blush` uses the last component of that path to select the Swift product.

For a jailbroken device, run `xc deb Blush`. It builds the library once and writes both packages to `Blush/build/` — `Blush_iphoneos-arm64.deb` for rootless and `Blush_iphoneos-arm.deb` for rootful.

## Limits

- The build targets arm64 iOS apps. It does not produce arm64e system tweaks.

## Credits

Oxytocin is licensed under the [GPL v3](LICENSE). The bundled [Shook](swift/Shook) code by Ginsu retains its [MIT license](swift/Shook/LICENSE).
