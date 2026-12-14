import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';

class InfoRow extends StatelessWidget {
  const InfoRow({
    Key? key,
    required this.title,
    required this.value,
  }) : super(key: key);

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(Spacing.s2_5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          const SizedBox(height: Spacing.s2_5),
          Row(
            spacing: Spacing.s4,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              Flexible(
                child: Text(value, style: theme.textTheme.bodyMedium),
              ),
            ],
          ),
          const SizedBox(height: Spacing.s2_5),
        ],
      ),
    );
  }
}
