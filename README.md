# FF Auto Network — iOS prototype

This is a SwiftUI prototype, not a working per-app network blocker.

## Important iOS limitation
A normal iOS app cannot selectively cut another app's network traffic. Per-app VPN routing/filtering requires Apple-supported Network Extension entitlements and the appropriate provisioning profile. An ordinary ESign certificate does not automatically grant these entitlements.

The current app only demonstrates a 2.5-second blocked/connected cycle in its own interface. It does **not** block Free Fire or change the device's network.

## Build
Open `FFAutoNetwork.xcodeproj` in Xcode on a Mac, choose a signing team, then build for a real iPhone. GitHub Actions can compile unsigned/simulator builds, but signing for your device requires your Apple signing assets and valid entitlements.

## Project
- `FFAutoNetworkApp.swift`: app entry point
- `ContentView.swift`: prototype interface and timer
- `.github/workflows/ios-build.yml`: cloud build workflow

Do not install profiles, certificates, or IPA files from unknown sources.
