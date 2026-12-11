import 'package:material_ui/material_ui.dart';
import 'package:storage_view_plus/src/models/models.dart';

class StorageViewerController extends ChangeNotifier {
  StorageViewerController(
    this._storage, {
    required this.onError,
    required this.onUpdate,
  });

  final StorageDriver _storage;
  final void Function(Object error, StackTrace stacktrace)? onError;
  final void Function(String message)? onUpdate;

  var _keys = <String>{};
  final _selectedKeys = <String>{};
  MapEntry<String, dynamic>? _selectedEntry;

  Set<String> get keys => _keys;
  Set<String> get selectedKeys => _selectedKeys;
  MapEntry<String, dynamic>? get selectedEntry => _selectedEntry;
  bool get isOneKeySelected => _selectedKeys.isNotEmpty;

  var _data = <String, dynamic>{};
  Map<String, dynamic> get data => _data;

  void selectEntry(MapEntry<String, dynamic> entry) {
    _selectedEntry = entry;
    notifyListeners();
  }

  Future<void> load() async {
    try {
      _keys = await _storage.getKeys();
      _data.clear();
      for (final key in keys) {
        final value = await _storage.read(key);
        _data[key] = value;
      }
      if (_data.isNotEmpty) {
        _selectedEntry ??= _data.entries.first;
      }

      notifyListeners();
    } catch (err, stack) {
      onError?.call(err, stack);
    }
  }

  void changeFilter(int index, bool asc) {}

  void search(String query) {
    try {
      final matches = _data.entries.where(
        (e) =>
            e.value.toString().contains(query) ||
            e.key.contains(query) ||
            e.value.runtimeType.toString().contains(query),
      );

      final matchedMap = <String, dynamic>{};
      matchedMap.addEntries(matches);
      _data = matchedMap;
      notifyListeners();
    } catch (err, stack) {
      onError?.call(err, stack);
    }
  }

  Future<void> delete(String key) async {
    try {
      await _storage.delete(key);
      onUpdate?.call('Value with key ($key) was deleted');
      await load();
    } catch (err, stack) {
      onError?.call(err, stack);
    }
  }

  Future<void> update(String key, dynamic value) async {
    try {
      await _storage.write(key: key, value: value);
      await load();
      onUpdate?.call('Value with key ($key) was updated');
    } catch (err, stack) {
      onError?.call(err, stack);
    }
  }

  Future<void> deleteSelectedEntries() async {
    final count = _selectedKeys.length;
    try {
      for (final key in _selectedKeys) {
        await _storage.delete(key);
      }
      onUpdate?.call('Successfully deleted ($count) entries');
      _selectedKeys.clear();
      await load();
    } catch (err, stack) {
      onError?.call(err, stack);
    }
  }

  void toggleAllKeys(bool? selected) {
    if (selected ?? true) {
      _selectedKeys.addAll(_keys);
      notifyListeners();
      return;
    }
    _selectedKeys.clear();
    notifyListeners();
  }

  void setKeySelected(String key) {
    if (_selectedKeys.contains(key)) {
      _selectedKeys.remove(key);
      notifyListeners();
      return;
    }
    _selectedKeys.add(key);
    notifyListeners();
  }
}
