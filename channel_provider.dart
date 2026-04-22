import 'package:flutter/foundation.dart';
import '../models/channel.dart';
import '../models/match.dart';
import '../services/channel_service.dart';
import '../utils/constants.dart';

enum LoadState { idle, loading, loaded, error }

class ChannelProvider extends ChangeNotifier {
  final _service = ChannelService.instance;

  LoadState _state      = LoadState.idle;
  String    _category   = AppConstants.catAll;
  String    _searchQuery = '';

  List<Channel>    _all     = [];
  List<MatchModel> _matches = [];
  String? _error;

  LoadState        get state    => _state;
  String           get category => _category;
  String?          get error    => _error;
  List<MatchModel> get matches  => _matches;

  List<Channel> get channels {
    List<Channel> list = _category == AppConstants.catAll
        ? _all
        : _all.where((c) => c.category == _category).toList();

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where((c) =>
              c.name.toLowerCase().contains(q) ||
              (c.currentProgram?.toLowerCase().contains(q) ?? false))
          .toList();
    }
    return list;
  }

  List<Channel> get liveChannels => _all.where((c) => c.isLive).toList();

  ChannelProvider() { load(); }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 600)); // simulate network
      _all     = _service.getAll();
      _matches = _service.todayMatches();
      _state   = LoadState.loaded;
    } catch (e) {
      _error = e.toString();
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void setCategory(String cat) {
    _category = cat;
    notifyListeners();
  }

  void setSearch(String q) {
    _searchQuery = q;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }
}
