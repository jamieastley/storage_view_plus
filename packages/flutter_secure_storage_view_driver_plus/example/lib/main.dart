import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage_view_driver_plus/flutter_secure_storage_view_driver_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/storage_view_plus.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const secureStorage = FlutterSecureStorage();
  final rnd = Random();
  await secureStorage.write(
    key: 'int ${rnd.nextInt(100).toString()}',
    value: '${rnd.nextInt(10000)}',
  );
  await secureStorage.write(
    key: 'double ${rnd.nextInt(100).toString()}',
    value: '${rnd.nextDouble()}',
  );
  await secureStorage.write(
    key: 'String  ${rnd.nextInt(100).toString()}',
    value: DateTime.now().toIso8601String(),
  );
  await secureStorage.write(
    key: 'bool ${rnd.nextInt(100).toString()}',
    value: 'false',
  );
  runApp(const SharedPreferencesExample(secureStorage: secureStorage));
}

class SharedPreferencesExample extends StatelessWidget {
  const SharedPreferencesExample({
    Key? key,
    required this.secureStorage,
  }) : super(key: key);

  final FlutterSecureStorage secureStorage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Storage Example',
      theme: buildStorageViewTheme(),
      home: Scaffold(
        body: StorageView(
          storageDriver: FlutterSecureStorageDriver(secureStorage),
        ),
      ),
    );
  }
}
