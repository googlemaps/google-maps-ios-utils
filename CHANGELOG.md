# Changelog

## [8.0.1](https://github.com/googlemaps/google-maps-ios-utils/compare/v8.0.0...v8.0.1) (2026-12-22)


### Bug Fixes

* validate GeoJSON types and array lengths in GMUGeoJSONParser ([#593](https://github.com/googlemaps/google-maps-ios-utils/issues/593)) ([a0163a1](https://github.com/googlemaps/google-maps-ios-utils/commit/a0163a195c47eacebe11af6876a8a245e89f5f19))

## [8.0.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v7.1.3...v8.0.0) (2026-12-14)


### ⚠ BREAKING CHANGES

* Minimum deployment target raised from iOS 16.0 to iOS 17.0. Apps still deploying to iOS 16 should stay on 7.1.x (which caps Maps SDK below 11.3.0).

### Features

* raise minimum deployment target to iOS 17 for Maps SDK 11.3.0+ ([#591](https://github.com/googlemaps/google-maps-ios-utils/issues/591)) ([045e0db](https://github.com/googlemaps/google-maps-ios-utils/commit/045e0dbb41f2d8b4659647cc6796877f73aebaac))

## [7.1.3](https://github.com/googlemaps/google-maps-ios-utils/compare/v7.1.2...v7.1.3) (2026-11-30)


### Bug Fixes

* cap Maps SDK for iOS below 11.3.0, which requires iOS 17 ([#583](https://github.com/googlemaps/google-maps-ios-utils/issues/583)) ([ab63bea](https://github.com/googlemaps/google-maps-ios-utils/commit/ab63bea4f718d98687eb6663666e544f2ea74e76))

## [7.1.2](https://github.com/googlemaps/google-maps-ios-utils/compare/v7.1.1...v7.1.2) (2026-10-16)


### Bug Fixes

* allow Maps SDK for iOS 11.x in Swift Package dependency range ([#580](https://github.com/googlemaps/google-maps-ios-utils/issues/580)) ([e17d3c6](https://github.com/googlemaps/google-maps-ios-utils/commit/e17d3c67193b288ca1326166d3fe85f67b96a14f))

## [7.1.1](https://github.com/googlemaps/google-maps-ios-utils/compare/v7.1.0...v7.1.1) (2026-09-24)


### Bug Fixes

* cast `kCGImageAlphaLast` to `CGBitmapInfo` to fix pod lib lint on Xcode 26.6 ([#578](https://github.com/googlemaps/google-maps-ios-utils/issues/578)) ([bd3ee35](https://github.com/googlemaps/google-maps-ios-utils/commit/bd3ee35df6ed9241fa1e3e0a14e3189ef445f7cf))
* Update GMUGridBasedClusterAlgorithm.m & GMUNonHierarchicalDistanceBasedAlgorithm.m to use Umbrella Header ([#577](https://github.com/googlemaps/google-maps-ios-utils/issues/577)) ([410db00](https://github.com/googlemaps/google-maps-ios-utils/commit/410db00447a4aeba3a71b076d22ff00c9aaa8737))

## [7.1.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v7.0.0...v7.1.0) (2026-01-21)


### Features

* add API-level usage attribution for component tracking. ([#568](https://github.com/googlemaps/google-maps-ios-utils/issues/568)) ([fc89ac2](https://github.com/googlemaps/google-maps-ios-utils/commit/fc89ac25a6be1c0c31c7f23d1f0464bf2174374b))

## [7.0.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v6.1.3...v7.0.0) (2025-12-15)


### ⚠ BREAKING CHANGES

* Changes in v6.1.1 were breaking and should have been v7.0.0:
    - iOS deployment target: 15.0 → 16.0
    - GoogleMaps dependency: ~> 9.0 → ~> 10.0
    - PR: https://github.com/googlemaps/google-maps-ios-utils/pull/546
    - Release PR: https://github.com/googlemaps/google-maps-ios-utils/pull/547

### Features

* fix semantic versioning issue and update README.md ([#565](https://github.com/googlemaps/google-maps-ios-utils/issues/565)) ([c5f6e74](https://github.com/googlemaps/google-maps-ios-utils/commit/c5f6e749688d48354fc7cd0348c3b824f7ad47b7)), closes [#563](https://github.com/googlemaps/google-maps-ios-utils/issues/563)

## [6.1.3](https://github.com/googlemaps/google-maps-ios-utils/compare/v6.1.2...v6.1.3) (2025-08-15)


### Bug Fixes

* resolve podspec conflict & set xcode version [@build](https://github.com/build)_test_cocoapod stage & update README with EEA terms links ([#554](https://github.com/googlemaps/google-maps-ios-utils/issues/554)) ([ff42018](https://github.com/googlemaps/google-maps-ios-utils/commit/ff420185b5df0a3043ae26aa0b263323f8fb5d7c))
* Update CI iOS version. ([#557](https://github.com/googlemaps/google-maps-ios-utils/issues/557)) ([628bfae](https://github.com/googlemaps/google-maps-ios-utils/commit/628bfaee1fff1ccff9e84ac4eb0626d1fe494903))

## [6.1.2](https://github.com/googlemaps/google-maps-ios-utils/compare/v6.1.1...v6.1.2) (2025-07-09)


### Bug Fixes

* Release workflow, which fails publish step & auto update readme by release-please-config ([#551](https://github.com/googlemaps/google-maps-ios-utils/issues/551)) ([c57575e](https://github.com/googlemaps/google-maps-ios-utils/commit/c57575e0b4e1650b60aa082ab87cc52e43aa8f41))

## [6.1.1](https://github.com/googlemaps/google-maps-ios-utils/compare/v6.1.0...v6.1.1) (2025-06-18)


### Bug Fixes

* Update iOS deployment target to 16.0 and GoogleMaps dependency to 10.0 ([#546](https://github.com/googlemaps/google-maps-ios-utils/issues/546)) ([b564e7a](https://github.com/googlemaps/google-maps-ios-utils/commit/b564e7aed2813712c623b807e18d3277600f2c81))

## [6.1.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v6.0.0...v6.1.0) (2024-11-07)


### Features

* **map:** allow custom iconView on GMSMarker subclasses ([#506](https://github.com/googlemaps/google-maps-ios-utils/issues/506)) ([125dfe5](https://github.com/googlemaps/google-maps-ios-utils/commit/125dfe516b0ad4497889da1ec3b6e02a38174ae9))

## [6.0.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v5.0.0...v6.0.0) (2024-07-31)


### ⚠ BREAKING CHANGES

* Raise the minimum supported iOS version to 15.0 and raise dependency on Maps SDK for iOS to v9.

### Features

* Raise the minimum supported iOS version to 15.0 and raise dependency on Maps SDK for iOS to v9. ([52c3d4d](https://github.com/googlemaps/google-maps-ios-utils/commit/52c3d4d6b5b7d182d64b6442d0ceb2b76afe372d))

## [5.0.0](https://github.com/googlemaps/google-maps-ios-utils/compare/v4.2.2...v5.0.0) (2024-07-30)


### ⚠ BREAKING CHANGES

* Bump minimum to iOS 14 ([#444](https://github.com/googlemaps/google-maps-ios-utils/issues/444))

### Features

* Bump minimum to iOS 14 ([#444](https://github.com/googlemaps/google-maps-ios-utils/issues/444)) ([bde2a17](https://github.com/googlemaps/google-maps-ios-utils/commit/bde2a17bb01b17fe82ecfc6197255acebbb84644))
