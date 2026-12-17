import 'package:flutter/foundation.dart';

import '/models/movie.dart';
import '/services/storage_service.dart';

class MovieActivityProvider extends ChangeNotifier {
  final StorageService _storage;

  MovieActivityProvider(this._storage) {
    _initialize();
  }

  List<Movie> _watchedMovies = [];
  List<Movie> _likedMovies = [];

  List<Movie> get watchedMovies => _watchedMovies;
  List<Movie> get likedMovies => _likedMovies;

  void _initialize() {
    _watchedMovies = _storage.loadWatchedMovies();
    _likedMovies = _storage.loadLikedMovies();
  }

  bool isWatched(int movieId) {
    return _watchedMovies.any((movie) => movie.id == movieId);
  }

  bool isLiked(int movieId) {
    return _likedMovies.any((movie) => movie.id == movieId);
  }

  Future<void> toggleWatched(Movie movie) async {
    if (isWatched(movie.id)) {
      _watchedMovies.removeWhere((item) => item.id == movie.id);
    } else {
      _watchedMovies.add(movie);
    }

    notifyListeners();

    await _storage.saveWatchedMovies(_watchedMovies);
  }

  Future<void> toggleLiked(Movie movie) async {
    if (isLiked(movie.id)) {
      _likedMovies.removeWhere((item) => item.id == movie.id);
    } else {
      _likedMovies.add(movie);
    }

    notifyListeners();

    await _storage.saveLikedMovies(_likedMovies);
  }
}
