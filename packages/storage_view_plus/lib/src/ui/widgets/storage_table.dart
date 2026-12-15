import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/controller/storage_viewer_controller.dart';
import 'package:storage_view_plus/src/ui/theme/consts.dart';
import 'package:storage_view_plus/src/ui/utils/responsive_helper.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/edit_field_form.dart';
import 'package:storage_view_plus/src/ui/widgets/modals/delete/delete_confirmation_modal.dart';

class StorageTable extends StatefulWidget {
  const StorageTable({
    Key? key,
    required this.controller,
    required this.storageEntries,
  }) : super(key: key);

  final StorageViewerController controller;
  final Map<String, dynamic> storageEntries;

  @override
  State<StorageTable> createState() => _StorageTableState();
}

class _StorageTableState extends State<StorageTable> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final responsive = ResponsiveHelper.of(context);
    final isSmallScreen = responsive.isSmallScreen;
    final theme = Theme.of(context);
    return Card(
      child: Container(
        margin: EdgeInsets.all(isSmallScreen ? 0 : Spacing.s5),
        decoration: BoxDecoration(
          borderRadius: isSmallScreen ? BorderRadius.zero : BorderRadius.circular(6),
        ),
        child: DataTable(
          showCheckboxColumn: true,
          onSelectAll: (selected) {
            widget.controller.toggleAllKeys(selected);
          },
          checkboxHorizontalMargin: Spacing.s4,
          horizontalMargin: isSmallScreen ? Spacing.s2_5 : Spacing.s5,
          columnSpacing: isSmallScreen ? Spacing.s5 : Spacing.s10,
          border: TableBorder.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
          columns: <DataColumn>[
            DataColumn(
              label: Container(
                constraints: BoxConstraints(maxWidth: size.width * 0.1),
                child: Text(
                  'Key',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              onSort: widget.controller.changeFilter,
            ),
            DataColumn(
              label: Text(
                'Value',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              onSort: widget.controller.changeFilter,
            ),
            DataColumn(
              label: Text(
                'Type',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              onSort: widget.controller.changeFilter,
            ),
            const DataColumn(label: Text('')),
          ],
          rows: widget.storageEntries.entries
              .map(
                (e) => DataRow(
                  selected: widget.controller.selectedKeys.contains(e.key),
                  onLongPress: () => _onCellTap(e),
                  onSelectChanged: (_) => widget.controller.setKeySelected(e.key),
                  cells: <DataCell>[
                    DataCell(
                      Container(
                        key: ValueKey(e.key),
                        constraints: isSmallScreen
                            ? null
                            : BoxConstraints(maxWidth: size.width * 0.2),
                        child: Text(
                          e.key,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      onTap: () => _onCellTap(e),
                    ),
                    DataCell(
                      Container(
                        key: ValueKey('${e.key}-${e.value}'),
                        constraints: isSmallScreen
                            ? BoxConstraints(maxWidth: size.width * 0.7)
                            : BoxConstraints(maxWidth: size.width * 0.2),
                        child: Text(
                          '${e.value}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      onTap: () => _onCellTap(e),
                    ),
                    DataCell(
                      Container(
                        constraints: isSmallScreen
                            ? null
                            : BoxConstraints(maxWidth: size.width * 0.2),
                        child: Text(
                          '${e.value.runtimeType}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      onTap: () => _onCellTap(e),
                    ),
                    DataCell(
                      Icon(
                        Icons.close,
                        key: ValueKey('delete-${e.key}'),
                        color: Colors.red,
                        size: Spacing.s6,
                      ),
                      onTap: () => _deleteByKey(e),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Future<void> _deleteByKey(MapEntry<String, dynamic> e) async {
    final confirmDelete = await showDialog<bool>(
      context: context,
      routeSettings: const RouteSettings(name: '/confirmDelete'),
      builder: (context) => const DeleteConfirmationModal(),
    );
    if (confirmDelete ?? false) {
      widget.controller.delete(e.key);
    }
  }

  void _onCellTap(MapEntry<String, dynamic> e) {
    if (ResponsiveHelper.of(context).isSmallScreen) {
      _showEditDialog(e);
      return;
    }
    widget.controller.selectEntry(e);
  }

  void _showEditDialog(MapEntry<String, dynamic> e) {
    showDialog(
      context: context,
      routeSettings: const RouteSettings(name: '/edit'),
      builder: (context) => Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: SingleChildScrollView(
          child: EditFieldForm(
            showCloseButton: true,
            width: double.infinity,
            entry: e,
            onDeleted: () {
              widget.controller.delete(e.key);
              Navigator.pop(context);
            },
            onUpdated: (value) {
              widget.controller.update(e.key, value);
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}
