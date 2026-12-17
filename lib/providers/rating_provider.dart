import 'package:flutter/foundation.dart';

import '/services/storage_service.dart';

class RatingProvider extends ChangeNotifier {
  final StorageService _storage;

  RatingProvider(this._storage);

  final Map<int, double> _ratings = {};

  double? getRating(int movieId) {
    return _ratings[movieId] ?? _storage.getRating(movieId);
  }

  Future<void> loadRating(int movieId) async {
    final rating = _storage.getRating(movieId);

    if (rating != null) {
      _ratings[movieId] = rating;
    } else {
      _ratings.remove(movieId);
    }

    notifyListeners();
  }

  Future<void> rateMovie(int movieId, double rating) async {
    if (rating < 0.5 || rating > 5) {
      throw ArgumentError('Rating must be between 0.5 and 5');
    }

    await _storage.saveRating(movieId, rating);
    _ratings[movieId] = rating;
    notifyListeners();
  }

  Future<void> removeRating(int movieId) async {
    _ratings.remove(movieId);
    await _storage.removeRating(movieId);
    notifyListeners();
  }
}
