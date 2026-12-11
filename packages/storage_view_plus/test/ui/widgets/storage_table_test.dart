import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:storage_view_plus/src/ui/storage_view_ui.dart';

import '../../mocks/mock_storage_driver.dart';
import '../../test_fixtures.dart';

void main() {
  final mockDriver = MockStorageDriver();

  tearDown(() {
    reset(mockDriver);
  });

  group('StorageTable', () {
    group('GIVEN data already exists', () {
      setUp(() {
        when(() => mockDriver.getKeys())
            .thenAnswer((_) => Future.value(storedKeyPairs.keys.toSet()));
        for (final MapEntry(:key, :value) in storedKeyPairs.entries) {
          when(() => mockDriver.read(key)).thenAnswer((_) => Future.value(value));
        }
      });

      testWidgets('WHEN StorageView is displayed '
          'THEN the keys for each entry should be found', (tester) async {
        await tester.pumpWidget(
          MaterialApp(home: StorageView(storageDriver: mockDriver)),
        );
        await tester.pumpAndSettle();

        for (final MapEntry(:key, :value) in storedKeyPairs.entries) {
          expect(find.byKey(ValueKey(key)), findsOneWidget);
          expect(
            find.descendant(
              of: find.byKey(ValueKey('$key-$value')),
              matching: find.text(value.toString(), findRichText: true),
            ),
            findsOneWidget,
          );
        }
      });
    });
  });
}
