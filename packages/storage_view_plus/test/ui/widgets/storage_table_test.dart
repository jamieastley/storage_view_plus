import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:storage_view_plus/src/ui/storage_view_ui.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/info_row.dart';

import '../../mocks/mock_route_observer.dart';
import '../../mocks/mock_storage_driver.dart';
import '../../test_fixtures.dart';

void main() {
  final mockDriver = MockStorageDriver();
  final mockRouteObserver = MockRouteObserver();

  tearDown(() {
    reset(mockDriver);
    reset(mockRouteObserver);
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

      testWidgets('WHEN the screen size is small '
          'AND a row is tapped '
          'THEN the edit dialog should be pushed '
          'AND the entry key and value should be found', (tester) async {
        final MapEntry(:key, :value) = storedKeyPairs.entries.firstWhere(
          (e) => e.key == 'stringKey',
        );
        tester.view.devicePixelRatio = 1.0;
        tester.view.physicalSize = const Size(750, 1000);

        // resets the screen to its original size after the test end
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          MaterialApp(
            home: StorageView(storageDriver: mockDriver),
            navigatorObservers: [mockRouteObserver],
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(ValueKey('$key-$value')));
        await tester.pumpAndSettle();

        verify(
          () => mockRouteObserver.didPush(
            any(
              that: isA<DialogRoute>().having(
                (route) => route.settings.name,
                'route name',
                '/edit',
              ),
            ),
            any(),
          ),
        ).called(1);
        expect(
          find.descendant(of: find.byType(InfoRow), matching: find.text(key)),
          findsOneWidget,
        );
        expect(
          find.widgetWithText(TextFormField, value.toString()),
          findsOneWidget,
        );
      });

      testWidgets('WHEN the screen size is large '
          'AND the stringKey row is tapped'
          'THEN the InfoRow should be found '
          'AND a TextFormField containing the entry value should be found', (tester) async {
        final MapEntry(:key, :value) = storedKeyPairs.entries.firstWhere(
          (e) => e.key == 'stringKey',
        );
        tester.view.devicePixelRatio = 1.0;
        tester.view.physicalSize = const Size(1080, 1000);

        // resets the screen to its original size after the test end
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          MaterialApp(
            home: StorageView(storageDriver: mockDriver),
            navigatorObservers: [mockRouteObserver],
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(ValueKey('$key-$value')));
        await tester.pumpAndSettle();

        expect(
          find.descendant(of: find.byType(InfoRow), matching: find.text(key)),
          findsOneWidget,
        );
        expect(
          find.widgetWithText(TextFormField, value.toString()),
          findsOneWidget,
        );
      });
    });
  });
}
