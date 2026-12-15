import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/typed/bool_selector/bool_selector_item.dart';

class BoolValueSelector extends StatefulWidget {
  const BoolValueSelector({
    Key? key,
    required this.value,
    required this.onChange,
  }) : super(key: key);

  final bool value;
  final ValueChanged<bool> onChange;

  @override
  State<BoolValueSelector> createState() => _BoolValueSelectorState();
}

class _BoolValueSelectorState extends State<BoolValueSelector> {
  var _value = false;

  @override
  void initState() {
    _value = widget.value;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BoolSelectorItem(
          key: const Key('boolSelectorTrue'),
          title: 'true',
          onTap: () => _onChange(true),
          selected: _value == true,
        ),
        const SizedBox(height: Spacing.s2_5),
        BoolSelectorItem(
          key: const Key('boolSelectorFalse'),
          title: 'false',
          onTap: () => _onChange(false),
          selected: _value == false,
        ),
      ],
    );
  }

  void _onChange(bool val) {
    widget.onChange(val);
    setState(() => _value = val);
  }
}
