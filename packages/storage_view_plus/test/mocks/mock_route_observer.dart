import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockRouteObserver extends Mock implements RouteObserver {
  factory MockRouteObserver() {
    registerFallbackValue(MaterialPageRoute<dynamic>(builder: (_) => const SizedBox.shrink()));
    return MockRouteObserver._();
  }

  MockRouteObserver._();
}
