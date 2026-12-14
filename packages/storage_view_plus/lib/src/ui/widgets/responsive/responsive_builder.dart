import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/utils/responsive_helper.dart';

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    Key? key,
    required this.smallScreen,
    required this.largeScreen,
    this.mediumScreen,
  }) : super(key: key);

  final WidgetBuilder smallScreen;
  final WidgetBuilder largeScreen;
  final WidgetBuilder? mediumScreen;

  @override
  Widget build(BuildContext context) {
    final r = ResponsiveHelper.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (r.isLargeScreen) {
          return largeScreen.call(context);
        }
        if (r.isMediumScreen) {
          if (mediumScreen != null) {
            return mediumScreen!.call(context);
          }
          return smallScreen.call(context);
        }

        return smallScreen.call(context);
      },
    );
  }
}
