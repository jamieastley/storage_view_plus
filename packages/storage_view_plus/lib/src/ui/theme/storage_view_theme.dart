import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';

ThemeData buildStorageViewTheme() => ThemeData(
  brightness: .dark,
  cardTheme: const CardThemeData(
    margin: .all(Spacing.s5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
  ),
  dataTableTheme: DataTableThemeData(
    headingTextStyle: const TextStyle(fontWeight: FontWeight.bold),
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.2),
        width: 1,
      ),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    hintStyle: TextStyle(
      color: Colors.white.withValues(alpha: 0.3),
      fontWeight: FontWeight.w500,
      fontSize: 16,
    ),
    floatingLabelStyle: const TextStyle(
      fontWeight: FontWeight.w600,
    ),
    filled: true,
    focusColor: Colors.white.withValues(alpha: 0.3),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    floatingLabelBehavior: FloatingLabelBehavior.never,
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(6),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: Colors.red),
    ),
    hoverColor: Colors.white.withValues(alpha: 0.1),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: BorderSide(
        color: Colors.white.withValues(alpha: 0.3),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(6),
    ),
  ),
);
