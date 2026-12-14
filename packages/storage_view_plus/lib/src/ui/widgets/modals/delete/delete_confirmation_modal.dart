import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';
import 'package:storage_view_plus/src/ui/utils/responsive_helper.dart';

class DeleteConfirmationModal extends StatelessWidget {
  const DeleteConfirmationModal({
    Key? key,
    this.title = 'Are you sure you want to delete this field?',
  }) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) => Center(
    child: Card(
      child: Container(
        width: ResponsiveHelper.of(context).isSmallScreen ? null : 370,
        margin: const EdgeInsets.all(Spacing.s5),
        padding: const EdgeInsets.all(Spacing.s5),
        child: Column(
          spacing: Spacing.s4,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Row(
              spacing: Spacing.s4,
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: SizedBox(
                    height: Spacing.buttonHeight,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          Theme.of(context).colorScheme.onInverseSurface,
                        ),
                      ),
                      child: const Text('No'),
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: Spacing.buttonHeight,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.red),
                      ),
                      child: const Text('Yes'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
