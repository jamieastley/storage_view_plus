## 0.4.0

- **BREAKING CHANGE**: feat(storage_view_plus)!: remove `StorageViewTheme` in favour of inheriting
  `ThemeData` (#12)
    - recreate Android/iOS/Web examples within `storage_view_plus`
    - adds initial widget tests for `StorageView`

## 0.3.0

- chore(storage_view_plus)!: migrate to material_ui (#10)
    - **BREAKING CHANGE**: require Flutter >=3.47, Dart >=3.13
    - remove dependency on `talker` and `talker_flutter`, expose callbacks to allow consumers to
      handle their own snackbars and logs
    - add initial unit/widget tests 

## 0.2.0

- chore!: migrate MaterialStateProperty -> WidgetStateProperty, require Flutter ^3.22 (#5⁠)

## 0.2.0-dev.1

- chore: rename package to prepare for pub.dev publish (#1)

## 0.1.0-dev.5

- Support talker ^5.0.0

Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.4

- Update package dependencies to address Privacy Manifest requirements

Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.3

- Update package dependencies and deprecations

Thanks to [jamieastley](https://github.com/jamieastley)

## 0.1.0-dev.2

- Add pubspec homepage

## 0.1.0-dev.1

- StorageView widget to see and interact with database data
- Read, Delete, Update operations
- StorageDriver interface to work with different database sources
- Minimum responsive UI for small and large screens
- Base fields validation and segmentation