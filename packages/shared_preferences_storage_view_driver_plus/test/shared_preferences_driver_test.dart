import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences_storage_view_driver_plus/shared_preferences_storage_view_driver_plus.dart';

import 'mocks/mock_shared_preferences.dart';
import 'test_fixtures.dart';

void main() {
  final mockSharedPrefs = MockSharedPreferences();

  setUp(() {
    when(
      () => mockSharedPrefs.reload(),
    ).thenAnswer((_) async => Future.value());
  });

  tearDown(() {
    reset(mockSharedPrefs);
    resetMocktailState();
  });

  group('SharedPreferencesDriver', () {
    group('GIVEN shared preferences contain stored values', () {
      setUp(() {
        when(
          () => mockSharedPrefs.getKeys(),
        ).thenReturn(TestFixtures.storedKeyPairs.keys.toSet());
        when(
          () => mockSharedPrefs.getBool(TestFixtures.boolKey),
        ).thenReturn(TestFixtures.storedKeyPairs[TestFixtures.boolKey]);
        when(
          () => mockSharedPrefs.getInt(TestFixtures.intKey),
        ).thenReturn(TestFixtures.storedKeyPairs[TestFixtures.intKey]);
        when(
          () => mockSharedPrefs.getDouble(TestFixtures.doubleKey),
        ).thenReturn(TestFixtures.storedKeyPairs[TestFixtures.doubleKey]);
        when(
          () => mockSharedPrefs.getString(TestFixtures.stringKey),
        ).thenReturn(TestFixtures.storedKeyPairs[TestFixtures.stringKey]);
        when(
          () => mockSharedPrefs.getStringList(TestFixtures.listKey),
        ).thenReturn(TestFixtures.storedKeyPairs[TestFixtures.listKey]);
      });

      test('WHEN getKeys is called '
          'THEN all stored keys are returned', () async {
        final driver = SharedPreferencesDriver(mockSharedPrefs);

        final keys = await driver.getKeys();

        expect(keys, containsAll(TestFixtures.storedKeyPairs.keys));
      });

      test('WHEN each supported type is read '
          'THEN its stored value is returned', () async {
        final driver = SharedPreferencesDriver(mockSharedPrefs);

        final boolValue = driver.read<bool>(TestFixtures.boolKey);
        final intValue = driver.read<int>(TestFixtures.intKey);
        final doubleValue = driver.read<double>(TestFixtures.doubleKey);
        final stringValue = driver.read<String>(TestFixtures.stringKey);
        final listValue = driver.read<List<String>>(TestFixtures.listKey);

        expect(boolValue, true);
        expect(intValue, 42);
        expect(doubleValue, 3.14);
        expect(stringValue, 'Hello, World!');
        expect(listValue, ['item1', 'item2', 'item3']);
      });
    });

    group('GIVEN shared preferences support writing values', () {
      setUp(() {
        when(
          () => mockSharedPrefs.setBool(any(), any()),
        ).thenAnswer((_) => Future.value(true));
        when(
          () => mockSharedPrefs.setInt(any(), any()),
        ).thenAnswer((_) => Future.value(true));
        when(
          () => mockSharedPrefs.setDouble(any(), any()),
        ).thenAnswer((_) => Future.value(true));
        when(
          () => mockSharedPrefs.setString(any(), any()),
        ).thenAnswer((_) => Future.value(true));
        when(
          () => mockSharedPrefs.setStringList(any(), any()),
        ).thenAnswer((_) => Future.value(true));
      });

      test('WHEN each supported type is written '
          'THEN the value is stored using the corresponding setter', () async {
        final driver = SharedPreferencesDriver(mockSharedPrefs);

        await driver.write<bool>(key: TestFixtures.boolKey, value: false);
        await driver.write<int>(key: TestFixtures.intKey, value: 100);
        await driver.write<double>(key: TestFixtures.doubleKey, value: 2.718);
        await driver.write<String>(
          key: TestFixtures.stringKey,
          value: 'Goodbye, World!',
        );
        await driver.write<List<String>>(
          key: TestFixtures.listKey,
          value: ['itemA', 'itemB'],
        );

        verifyInOrder([
          () => mockSharedPrefs.setBool(TestFixtures.boolKey, false),
          () => mockSharedPrefs.setInt(TestFixtures.intKey, 100),
          () => mockSharedPrefs.setDouble(TestFixtures.doubleKey, 2.718),
          () => mockSharedPrefs.setString(
            TestFixtures.stringKey,
            'Goodbye, World!',
          ),
          () => mockSharedPrefs.setStringList(TestFixtures.listKey, [
            'itemA',
            'itemB',
          ]),
        ]);
      });
    });
  });
}
