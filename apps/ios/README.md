# It Depends iOS

Swift + SwiftUI client for **It Depends / Дилеми BA**.

## Status

This folder is a **source skeleton**. A full `.xcodeproj` / `.xcworkspace` was not generated here (Linux CI / cloud agents cannot run Xcode).

On a Mac with Xcode 16+:

1. Open Xcode → File → New → Project → App (SwiftUI, Swift).
2. Product name: `ItDepends`, organization as you prefer, bundle id e.g. `com.itdepends.app`.
3. Replace the generated `App` / `ContentView` with the sources under `ItDepends/`.
4. Or use [XcodeGen](https://github.com/yonaskolb/XcodeGen) with a future `project.yml` if the team adds one.

## Sources

| Path | Role |
| --- | --- |
| `ItDepends/ItDependsApp.swift` | `@main` app entry |
| `ItDepends/ContentView.swift` | Placeholder home screen |

## Local (macOS)

Open the project in Xcode, select an iOS Simulator, Run (⌘R).
