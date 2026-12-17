import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';

import '/models/movie.dart';
import '/services/movie_service.dart';

class MovieProvider extends ChangeNotifier {
  final MovieService _movieService;

  MovieProvider(this._movieService);

  String _language = 'en-US';

  String get language => _language;

  bool get isArabic => _language == 'ar-EG';

  List<Movie> _popularMovies = [];
  List<Movie> _trendingMovies = [];
  List<Movie> _searchResults = [];

  bool _isLoading = false;
  String? _errorMessage;

  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get trendingMovies => _trendingMovies;
  List<Movie> get searchResults => _searchResults;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> changeLanguage(String language) async {
    if (_language == language) return;

    _language = language;

    notifyListeners();

    await Future.wait([fetchPopularMovies(), fetchTrendingMovies()]);
  }

  Future<void> fetchPopularMovies() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _popularMovies = await _movieService.getPopularMovies(
        language: _language,
      );
    } on DioException catch (error) {
      _errorMessage = _getErrorMessage(error);
    } catch (error) {
      _errorMessage = 'Something went wrong. Please try again.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchTrendingMovies() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _trendingMovies = await _movieService.getTrendingMovies(
        language: _language,
      );
    } on DioException catch (error) {
      _errorMessage = _getErrorMessage(error);
    } catch (error) {
      _errorMessage = 'Something went wrong. Please try again.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      _searchResults = [];
      _errorMessage = null;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _searchResults = await _movieService.searchMovies(
        query.trim(),
        language: _language,
      );
    } on DioException catch (error) {
      _errorMessage = _getErrorMessage(error);
    } catch (error) {
      _errorMessage = 'Something went wrong. Please try again.';
    }

    _isLoading = false;
    notifyListeners();
  }

  String _getErrorMessage(DioException error) {
    if (error.response?.statusCode == 401) {
      return 'Invalid TMDB access token.';
    }

    if (error.response?.statusCode == 404) {
      return 'The requested movies were not found.';
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return 'Connection timed out. Please try again.';
    }

    if (error.type == DioExceptionType.connectionError) {
      return 'No internet connection.';
    }

    return 'Unable to load movies. Please try again.';
  }
}
