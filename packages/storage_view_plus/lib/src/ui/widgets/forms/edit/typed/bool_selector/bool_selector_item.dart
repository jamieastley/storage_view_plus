import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';

class BoolSelectorItem extends StatelessWidget {
  const BoolSelectorItem({
    Key? key,
    required this.onTap,
    required this.title,
    required this.selected,
  }) : super(key: key);

  final VoidCallback onTap;
  final String title;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.s2_5,
          vertical: Spacing.s4,
        ),
        decoration: BoxDecoration(
          color: t.cardColor,
          border: Border.all(
            color: !selected ? Colors.transparent : t.highlightColor,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white.withValues(alpha: 0.3),
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
