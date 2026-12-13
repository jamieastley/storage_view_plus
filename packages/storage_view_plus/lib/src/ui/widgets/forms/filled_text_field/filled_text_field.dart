import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class FilledTextField extends StatelessWidget {
  const FilledTextField({
    Key? key,
    this.hintText,
    this.controller,
    this.onTap,
    this.autoFocus = false,
    this.inputFormatters,
    this.keyboardType,
    this.validator,
    this.textAlign = TextAlign.start,
    this.enabled,
  }) : super(key: key);

  final String? hintText;
  final TextEditingController? controller;
  final Function()? onTap;
  final bool autoFocus;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextAlign textAlign;
  final bool? enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardAppearance: Brightness.dark,
      controller: controller,
      textAlign: textAlign,
      enabled: enabled,
      onTap: onTap ?? () {},
      autofocus: autoFocus,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      decoration: InputDecoration(hintText: hintText),
    );
  }

}
