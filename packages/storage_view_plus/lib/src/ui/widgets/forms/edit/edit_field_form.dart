import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/extensions/map_entry.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';
import 'package:storage_view_plus/src/ui/utils/responsive_helper.dart';
import 'package:storage_view_plus/src/ui/utils/validator/validator.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/info_row.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/typed/bool_selector/bool_selector.dart';
import 'package:storage_view_plus/src/ui/widgets/modals/delete/delete_confirmation_modal.dart';

class EditFieldForm extends StatefulWidget {
  const EditFieldForm({
    Key? key,
    required this.entry,
    required this.onDeleted,
    required this.onUpdated,
    required this.showCloseButton,
    this.margin,
    this.width,
  }) : super(key: key);

  final MapEntry<String, dynamic> entry;
  final VoidCallback onDeleted;
  final Function(dynamic value) onUpdated;
  final EdgeInsets? margin;
  final double? width;
  final bool showCloseButton;

  @override
  State<EditFieldForm> createState() => _EditFieldFormState();
}

class _EditFieldFormState extends State<EditFieldForm> {
  final _textController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var _boolValueUpdated = false;

  @override
  void initState() {
    _textController.text = widget.entry.value.toString();
    if (widget.entry.isBool) {
      _boolValueUpdated = widget.entry.value == 'true';
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant EditFieldForm oldWidget) {
    if (oldWidget.entry.key != widget.entry.key) {
      _textController.text = widget.entry.value.toString();
      if (widget.entry.isBool) {
        _boolValueUpdated = widget.entry.value == 'true';
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = ResponsiveHelper.of(context).isLargeScreen;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.s5),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Edit storage entry',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      if (widget.showCloseButton)
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Entry data (${widget.entry.value.runtimeType.toString()})',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  InfoRow(title: 'Key', value: widget.entry.key),
                  const SizedBox(height: 30),
                  Text(
                    'Edit value',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  if (widget.entry.isNum || widget.entry.isString)
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        key: const Key('editValueInput'),
                        style: Theme.of(context).textTheme.bodyLarge,
                        controller: _textController,
                        maxLines: null,
                        minLines: 3,
                        validator: _getValidator(),
                        decoration: const InputDecoration(hintText: 'Value'),
                      ),
                    )
                  else if (widget.entry.isBool)
                    BoolValueSelector(
                      value: widget.entry.value,
                      onChange: (val) {
                        _boolValueUpdated = val;
                      },
                    ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Center(
                  child: Wrap(
                    alignment: .center,
                    spacing: 20,
                    runSpacing: 20,
                    direction: Axis.horizontal,
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: Spacing.buttonHeight,
                          minWidth: isLargeScreen ? 150 : 100,
                        ),
                        child: ElevatedButton.icon(
                          onPressed: _onDeleteTap,
                          label: const Text('Delete'),
                          icon: const Icon(Icons.close),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(Colors.red),
                          ),
                        ),
                      ),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: Spacing.buttonHeight,
                          minWidth: isLargeScreen ? 150 : 100,
                        ),
                        child: ElevatedButton.icon(
                          onPressed: _onSaveTap,
                          label: const Text('Save'),
                          icon: const Icon(Icons.save),
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(Colors.blue),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSaveTap() {
    if (widget.entry.isBool) {
      widget.onUpdated(_boolValueUpdated);

      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      widget.onUpdated(
        _parseValueFromText(_textController.text),
      );
    }
  }

  Future<void> _onDeleteTap() async {
    final confirmDelete = await showDialog<bool>(
      context: context,
      builder: (context) => const DeleteConfirmationModal(),
    );
    if (confirmDelete ?? false) {
      widget.onDeleted();
    }
  }

  dynamic _parseValueFromText(String value) {
    if (widget.entry.isInt) {
      return int.tryParse(value);
    }
    if (widget.entry.isDouble) {
      return double.tryParse(value);
    }
    return value;
  }

  String? Function(String? val)? _getValidator() {
    final validator = Validator();
    if (widget.entry.isInt) {
      return validator.isInt;
    }
    if (widget.entry.isDouble) {
      return validator.isDouble;
    }
    if (widget.entry.isString) {
      return validator.isString;
    }
    return validator.isNotEmpty;
  }
}
