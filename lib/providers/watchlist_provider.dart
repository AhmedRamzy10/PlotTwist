import 'package:flutter/foundation.dart';

import '/models/movie.dart';
import '/services/storage_service.dart';

class WatchlistProvider extends ChangeNotifier {
  final StorageService _storage;

  List<Movie> _watchlist = [];

  WatchlistProvider(this._storage);

  List<Movie> get watchlist => _watchlist;

  Future<void> initialize() async {
    _watchlist = _storage.loadWatchlist();
    notifyListeners();
  }

  bool isInWatchlist(int movieId) {
    return _watchlist.any((movie) => movie.id == movieId);
  }

  Future<void> addMovie(Movie movie) async {
    if (isInWatchlist(movie.id)) {
      return;
    }

    _watchlist = [..._watchlist, movie];

    await _storage.saveWatchlist(_watchlist);

    notifyListeners();
  }

  Future<void> removeMovie(int movieId) async {
    _watchlist = _watchlist.where((movie) => movie.id != movieId).toList();

    await _storage.saveWatchlist(_watchlist);

    notifyListeners();
  }

  Future<void> toggleMovie(Movie movie) async {
    if (isInWatchlist(movie.id)) {
      await removeMovie(movie.id);
    } else {
      await addMovie(movie);
    }
  }

  Future<void> clearWatchlist() async {
    _watchlist = [];

    await _storage.saveWatchlist(_watchlist);

    notifyListeners();
  }
}
