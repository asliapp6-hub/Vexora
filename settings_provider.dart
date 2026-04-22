import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../utils/constants.dart';

class SettingsProvider extends ChangeNotifier {
  late Box _box;

  bool   _autoPlay       = true;
  String _defaultQuality = 'HD';

  SettingsProvider() {
    _box           = Hive.box(AppConstants.settingsBox);
    _autoPlay       = _box.get(AppConstants.keyAutoPlay,       defaultValue: true)  as bool;
    _defaultQuality = _box.get(AppConstants.keyDefaultQuality, defaultValue: 'HD')  as String;
  }

  bool   get autoPlay       => _autoPlay;
  String get defaultQuality => _defaultQuality;

  void setAutoPlay(bool v) {
    _autoPlay = v;
    _box.put(AppConstants.keyAutoPlay, v);
    notifyListeners();
  }

  void setQuality(String q) {
    _defaultQuality = q;
    _box.put(AppConstants.keyDefaultQuality, q);
    notifyListeners();
  }
}
