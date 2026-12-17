import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';

import '/models/movie.dart';
import '/models/cast_member.dart';
import '/models/movie_video.dart';
import '/services/movie_service.dart';

class MovieDetailsProvider extends ChangeNotifier {
  final MovieService _movieService;

  MovieDetailsProvider({required this._movieService});

  Movie? _movie;
  List<CastMember> _cast = [];
  List<MovieVideo> _videos = [];

  bool _isLoading = false;
  String? _errorMessage;

  String _language = 'en-US';

  Movie? get movie => _movie;
  List<CastMember> get cast => _cast;
  List<MovieVideo> get videos => _videos;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get language => _language;

  MovieVideo? get trailer {
    for (final video in _videos) {
      if (video.site == 'YouTube' &&
          video.type == 'Trailer' &&
          video.key.isNotEmpty) {
        return video;
      }
    }

    return null;
  }

  Future<void> fetchMovieDetails(
    int movieId, {
    String language = 'en-US',
  }) async {
    _language = language;

    _isLoading = true;
    _errorMessage = null;

    _movie = null;
    _cast = [];
    _videos = [];

    notifyListeners();

    try {
      final data = await _movieService.getMovieDetailsBundle(
        movieId,
        language: _language,
      );

      _movie = Movie.fromJson(data);

      final credits = data['credits'] as Map<String, dynamic>? ?? {};

      final castData = credits['cast'] as List<dynamic>? ?? [];

      _cast = castData.map((item) {
        return CastMember.fromJson(Map<String, dynamic>.from(item as Map));
      }).toList();

      final videosData = data['videos'] as Map<String, dynamic>? ?? {};

      final videoResults = videosData['results'] as List<dynamic>? ?? [];

      _videos = videoResults.map((item) {
        return MovieVideo.fromJson(Map<String, dynamic>.from(item as Map));
      }).toList();
    } on DioException catch (error) {
      _errorMessage = error.message ?? 'Failed to load movie details.';
    } catch (error) {
      _errorMessage = 'Something went wrong while loading movie details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
