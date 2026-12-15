<h1 align="center"> StorageViewPlus 🔎</h1>
<h3 align="center"> Flutter inspector tool for any database, storage and shared_preferences. <br>Check and modify database values from UI of application.</h3>
<p align="center">A maintained fork of <a href="https://github.com/Frezyx/storage_view">Frezyx/storage_view</a>, who created the original StorageView packages.</p>

<div align="center" >
  <a href="https://github.com/jamieastley/storage_view_plus/blob/main/docs/assets/storage_view_desktop.gif?raw=true">
    <img src="https://github.com/jamieastley/storage_view_plus/blob/main/docs/assets/storage_view_desktop.gif?raw=true"/>
  </a>
</div>

## Getting started

Follow these steps to use this package

### Add dependency

```yaml
dependencies:
  shared_preferences_storage_view_driver_plus: <version>
```

### Add import package

```dart
import 'package:shared_preferences_storage_view_driver_plus/shared_preferences_storage_view_driver_plus.dart';
```

### Implement StorageView

After the driver was connected, you can use StorageView anywhere in your application.

```dart
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final driver = SharedPreferencesStorageViewDriver();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // optional - can be omitted to inherit your apps styling
      theme: buildStorageViewTheme(),
      home: Scaffold(
        body: StorageView(storageDriver: driver),
      ),
    );
  }
}
```

## Issues

For any issues, please create an issue on the
correct [GitHub repository](https://github.com/jamieastley/storage_view_plus/issues).
