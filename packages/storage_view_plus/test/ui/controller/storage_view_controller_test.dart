import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:storage_view_plus/src/ui/controller/storage_viewer_controller.dart';

import '../../mocks/mock_storage_driver.dart';
import '../../test_fixtures.dart';

void main() {
  final mockDriver = MockStorageDriver();

  tearDown(() {
    reset(mockDriver);
  });

  group('StorageViewerController', () {
    group('Create', () {
      for (final MapEntry(:key, value: value) in storedKeyPairs.entries) {
        test('create with $key and $value', () async {
          final completer = Completer<String>();
          when(() => mockDriver.write(key: key, value: value))
              .thenAnswer((_) async => Future.value());
          when(() => mockDriver.read(key)).thenAnswer((_) async => value);
          when(() => mockDriver.getKeys())
              .thenAnswer((_) async => Set.unmodifiable([key]));

          final controller = StorageViewerController(
            mockDriver,
            onError: null,
            onUpdate: (message) => completer.complete(message),
          );

          await controller.update(key, value);

          expect(controller.data[key], value);
          verifyInOrder([
            () => mockDriver.write(key: key, value: value),
            () => mockDriver.getKeys(),
          ]);
        });
      }
    });

    group('Read', () {
      setUp(() {
        for (final MapEntry(:key, value: value) in storedKeyPairs.entries) {
          when(() => mockDriver.read(key)).thenAnswer((_) async => value);
        }
        when(() => mockDriver.getKeys())
            .thenAnswer((_) async => Set.unmodifiable(storedKeyPairs.keys));
      });

      test('read each value', () async {
        final controller = StorageViewerController(
          mockDriver,
          onError: null,
          onUpdate: null,
        );

        await controller.load();

        for (final MapEntry(:key, value: value) in storedKeyPairs.entries) {
          expect(controller.data[key], value);
        }
      });
    });

    group('Update', () {
      test('update an existing value', () async {
        const key = 'stringKey';
        const oldValue = 'Hello, World!';
        const updatedValue = 'Updated value';
        var readCount = 0;
        final completer = Completer<String>();

        when(() => mockDriver.getKeys())
            .thenAnswer((_) async => Set.unmodifiable([key]));
        when(() => mockDriver.read(key)).thenAnswer((_) async {
          readCount++;
          return readCount == 1 ? oldValue : updatedValue;
        });
        when(() => mockDriver.write<dynamic>(key: key, value: updatedValue))
            .thenAnswer((_) async => Future.value());

        final controller = StorageViewerController(
          mockDriver,
          onError: null,
          onUpdate: completer.complete,
        );
        addTearDown(controller.dispose);

        await controller.load();
        await controller.update(key, updatedValue);

        expect(controller.data[key], updatedValue);
        expect(await completer.future, 'Value with key ($key) was updated');
        verifyInOrder([
          () => mockDriver.write<dynamic>(key: key, value: updatedValue),
          () => mockDriver.getKeys(),
        ]);
      });
    });

    group('Delete', () {
      test('delete a value', () async {
        const key = 'stringKey';
        final keys = {key};
        final completer = Completer<String>();

        when(() => mockDriver.getKeys())
            .thenAnswer((_) async => Set.unmodifiable(keys));
        when(() => mockDriver.read(key)).thenAnswer((_) async => storedKeyPairs[key]);
        when(() => mockDriver.delete(key)).thenAnswer((_) async {
          keys.remove(key);
        });

        final controller = StorageViewerController(
          mockDriver,
          onError: null,
          onUpdate: completer.complete,
        );
        addTearDown(controller.dispose);

        await controller.load();
        await controller.delete(key);

        expect(controller.data, isEmpty);
        expect(await completer.future, 'Value with key ($key) was deleted');
        verifyInOrder([
          () => mockDriver.delete(key),
          () => mockDriver.getKeys(),
        ]);
      });

      test('delete selected values', () async {
        final keys = storedKeyPairs.keys.toSet();
        final completer = Completer<String>();

        when(() => mockDriver.getKeys())
            .thenAnswer((_) async => Set.unmodifiable(keys));
        for (final MapEntry(:key, value: value) in storedKeyPairs.entries) {
          when(() => mockDriver.read(key)).thenAnswer((_) async => value);
        }
        when(() => mockDriver.delete(any())).thenAnswer((invocation) async {
          keys.remove(invocation.positionalArguments.single as String);
        });

        final controller = StorageViewerController(
          mockDriver,
          onError: null,
          onUpdate: completer.complete,
        );
        addTearDown(controller.dispose);

        await controller.load();
        controller.toggleAllKeys(true);
        await controller.deleteSelectedEntries();

        expect(controller.data, isEmpty);
        expect(controller.selectedKeys, isEmpty);
        expect(await completer.future, 'Successfully deleted (5) entries');
        verify(() => mockDriver.delete(any())).called(5);
      });
    });
  });
}
