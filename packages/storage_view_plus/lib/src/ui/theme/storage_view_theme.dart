import 'package:material_ui/material_ui.dart';

const _columnTitleTextStyle = TextStyle(color: Colors.white, fontWeight: FontWeight.bold);

const _cellTextStyle = TextStyle(color: Colors.white);

const _deleteIconTheme = IconThemeData(
  color: Colors.red,
  size: 20,
);

const _textFieldBorder = OutlineInputBorder(borderSide: BorderSide(color: Colors.white));
const _textFieldErrorBorder = OutlineInputBorder(borderSide: BorderSide(color: Colors.red));

const _editValueInputDecoration = InputDecoration(
  hintStyle: TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.w500,
    fontSize: 16,
  ),
  floatingLabelStyle: TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.w600,
  ),
  filled: true,
  fillColor: Color(0xFF3C3E4E),
  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
  floatingLabelBehavior: FloatingLabelBehavior.never,
  enabledBorder: _textFieldBorder,
  focusedBorder: _textFieldBorder,
  border: _textFieldBorder,
  errorBorder: _textFieldErrorBorder,
);

const backgroundColour = Color(0xFF1E1F28);

class StorageViewTheme {
  const StorageViewTheme({
    this.backgroundColor = const Color(0xFF1E1F28),
    this.cellTextStyle = _cellTextStyle,
    this.columnTitleTextStyle = _columnTitleTextStyle,
    this.deleteIconTheme = _deleteIconTheme,
    this.tableBorder,
    this.checkboxTheme,
    this.editValueInputDecoration = _editValueInputDecoration,
    this.editValueTextStyle = const TextStyle(color: Colors.white),
    this.deleteIcon,
    this.cardColor = const Color(0xFF2A2C36),
    this.lightCardColor = const Color(0xFF3C3E4E),
  });

  final Color backgroundColor;
  final TextStyle? cellTextStyle;
  final TextStyle? columnTitleTextStyle;
  final IconThemeData? deleteIconTheme;
  final TableBorder? tableBorder;
  final CheckboxThemeData? checkboxTheme;
  final InputDecoration? editValueInputDecoration;
  final TextStyle? editValueTextStyle;
  final Widget? deleteIcon;
  final Color cardColor;
  final Color lightCardColor;

  factory StorageViewTheme.fromFlutterTheme(BuildContext context) {
    final t = Theme.of(context);
    return StorageViewTheme(
      backgroundColor: t.colorScheme.surface,
      cellTextStyle: t.textTheme.bodyLarge,
      columnTitleTextStyle: t.textTheme.titleLarge,
      deleteIconTheme: t.primaryIconTheme,
      editValueTextStyle: t.textTheme.bodyLarge,
    );
  }
}

ThemeData buildStorageViewTheme() => ThemeData(
  brightness: .dark,
  cardTheme: const CardThemeData(
    margin: .all(20),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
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
    // fillColor: backgroundColour,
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
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
  ),
  dataTableTheme: const DataTableThemeData(
    headingTextStyle: _columnTitleTextStyle,
    dataTextStyle: _cellTextStyle,
  ),
);
