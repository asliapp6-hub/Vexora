import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../utils/constants.dart';

class FavoritesProvider extends ChangeNotifier {
  late Box _box;
  final Set<String> _ids = {};

  FavoritesProvider() {
    _box = Hive.box(AppConstants.favoritesBox);
    _ids.addAll((_box.get('ids', defaultValue: <String>[]) as List).cast<String>());
  }

  Set<String> get ids => Set.unmodifiable(_ids);

  bool isFav(String id) => _ids.contains(id);

  void toggle(String id) {
    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }
    _save();
    notifyListeners();
  }

  void _save() => _box.put('ids', _ids.toList());
}
