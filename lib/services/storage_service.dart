import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '/models/movie.dart';

class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  Future<void> _saveMovies(String key, List<Movie> movies) async {
    final movieList = movies.map((movie) {
      return movie.toJson();
    }).toList();

    await _prefs.setString(key, jsonEncode(movieList));
  }

  List<Movie> _loadMovies(String key) {
    final encodedMovies = _prefs.getString(key);

    if (encodedMovies == null) {
      return <Movie>[];
    }

    final decodedMovies = jsonDecode(encodedMovies) as List<dynamic>;

    return decodedMovies.map<Movie>((movie) {
      return Movie.fromJson(Map<String, dynamic>.from(movie as Map));
    }).toList();
  }

  Future<void> saveWatchlist(List<Movie> movies) async {
    await _saveMovies('watchlist', movies);
  }

  List<Movie> loadWatchlist() {
    return _loadMovies('watchlist');
  }

  Future<void> saveWatchedMovies(List<Movie> movies) async {
    await _saveMovies('watchedMovies', movies);
  }

  List<Movie> loadWatchedMovies() {
    return _loadMovies('watchedMovies');
  }

  Future<void> saveLikedMovies(List<Movie> movies) async {
    await _saveMovies('likedMovies', movies);
  }

  List<Movie> loadLikedMovies() {
    return _loadMovies('likedMovies');
  }

  Future<void> saveRating(int movieId, double rating) async {
    await _prefs.setDouble('rating_$movieId', rating);
  }

  double? getRating(int movieId) {
    return _prefs.getDouble('rating_$movieId');
  }

  Future<void> removeRating(int movieId) async {
    await _prefs.remove('rating_$movieId');
  }

  Future<void> saveLoginStatus(bool isLoggedIn) async {
    await _prefs.setBool('isLoggedIn', isLoggedIn);
  }

  bool getLoginStatus() {
    return _prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> clearLoginStatus() async {
    await _prefs.remove('isLoggedIn');
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }

  Future<void> saveLanguage(String language) async {
    await _prefs.setString('appLanguage', language);
  }

  String getLanguage() {
    return _prefs.getString('appLanguage') ?? 'en';
  }

  Future<void> clearLanguage() async {
    await _prefs.remove('appLanguage');
  }
}
