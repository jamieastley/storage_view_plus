## 0.2.0

- recreate example platforms
- refactor `SharedPreferencesDriver` to prefer pattern matching within read/write methods
- invoke `SharedPreferences.reload()`
- added `SharedPreferencesAsyncDriver` and `SharedPreferencesWithCache` drivers to align with
  `shared_preferences`
- added unit tests to verify drivers

#### **BREAKING CHANGES**

- `SharedPreferencesDriver` will now throw an `UnsupportedError` if an unsupported type is passed to
  the read/write methods
- `SharedPreferences` is now private within `SharedPreferencesDriver`
- removed `FutureOr` within `SharedPreferences` and align return types to what `SharedPreferences`
  returns

## 0.1.0

- rename package and publish to pub.dev
- bump to shared_preferences: ^2.5.6

#### **BREAKING CHANGES**

- depend on `storage_view_plus` instead of `storage_view`
- raise minimum Dart/Flutter versions to align with `shared_preferences` package
  - Dart >=3.11.0
  - Flutter >=3.41.0

## 0.1.0-dev.5

- Support talker ^5.0.0
  - Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.4

- Update package dependencies to address Privacy Manifest requirements
  - Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.3

- Update package dependencies and deprecations
  - Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.2

- Add pubspec homepage

## 0.1.0-dev.1

- CRUD operations for shared_preferences