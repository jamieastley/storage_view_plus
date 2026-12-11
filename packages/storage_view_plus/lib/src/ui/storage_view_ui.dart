import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/ui/controller/storage_viewer_controller.dart';
import 'package:storage_view_plus/src/ui/theme/storage_view_theme.dart';
import 'package:storage_view_plus/src/ui/utils/responsive_helper.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/edit/edit_field_form.dart';
import 'package:storage_view_plus/src/ui/widgets/forms/filled_text_field/filled_text_field.dart';
import 'package:storage_view_plus/src/ui/widgets/modals/delete/delete_confirmation_modal.dart';
import 'package:storage_view_plus/src/ui/widgets/responsive/responsive_builder.dart';
import 'package:storage_view_plus/src/ui/widgets/storage_table.dart';
import 'package:storage_view_plus/storage_view_plus.dart';

class StorageView extends StatefulWidget {
  const StorageView({
    Key? key,
    required this.storageDriver,
    this.onUpdate,
    this.onError,
    this.theme = const StorageViewTheme(),
  }) : super(key: key);

  final StorageViewTheme theme;
  final StorageDriver storageDriver;
  final void Function(Object error, StackTrace stacktrace)? onError;
  final void Function(String message)? onUpdate;

  @override
  State<StorageView> createState() => _StorageViewState();
}

class _StorageViewState extends State<StorageView> {
  late final StorageViewerController _controller;
  final _searchController = TextEditingController();
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    _controller = StorageViewerController(
      widget.storageDriver,
      onUpdate: widget.onUpdate,
      onError: widget.onError,
    )..load();

    _searchController.addListener(() {
      if (_searchController.text.isEmpty) {
        _controller.load();
      }
      _controller.search(_searchController.text);
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper.of(context);
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: responsive.isSmallScreen
          ? widget.theme.cardColor
          : widget.theme.backgroundColor,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final storageEntries = _controller.data;
          return Theme(
            data: ThemeData(
              checkboxTheme:
                  widget.theme.checkboxTheme ?? _getDefaultCheckboxTheme(),
            ),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  toolbarHeight: 70,
                  backgroundColor: widget.theme.cardColor,
                  automaticallyImplyLeading: false,
                  title: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: FilledTextField(
                      controller: _searchController,
                      theme: widget.theme,
                      hintText: 'Search',
                    ),
                  ),
                  floating: true,
                ),
                SliverToBoxAdapter(
                  child: ResponsiveBuilder(
                    largeScreen: (context) => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StorageTable(
                          theme: widget.theme,
                          controller: _controller,
                          storageEntries: storageEntries,
                        ),
                        if (_controller.selectedEntry != null)
                          Expanded(
                            flex: 1,
                            child: EditFieldForm(
                              theme: widget.theme,
                              margin: EdgeInsets.zero,
                              entry: _controller.selectedEntry!,
                              onDeleted: () {
                                _controller.delete(
                                  _controller.selectedEntry!.key,
                                );
                              },
                              onUpdated: (value) {
                                _controller.update(
                                  _controller.selectedEntry!.key,
                                  value,
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                    smallScreen: (context) => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: StorageTable(
                        theme: widget.theme,
                        controller: _controller,
                        storageEntries: storageEntries,
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 70)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (_controller.isOneKeySelected) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 40,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final confirmDelete = await showDialog<bool>(
                            context: context,
                            builder: (context) => DeleteConfirmationModal(
                              theme: widget.theme,
                              title: 'Are you really want to delete all these fields?',
                            ),
                          );
                          if (confirmDelete ?? false) {
                            _controller.deleteSelectedEntries();
                          }
                        },
                        label: const Text('Delete all'),
                        icon: const Icon(Icons.delete),
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(Colors.red),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () => _controller.toggleAllKeys(false),
                        child: const Text('Cancel'),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  _getDefaultCheckboxTheme() {
    return CheckboxThemeData(
      checkColor: WidgetStateProperty.all(Colors.white),
      side: WidgetStateBorderSide.resolveWith(
        (_) => const BorderSide(width: 1, color: Colors.white),
      ),
    );
  }
}
