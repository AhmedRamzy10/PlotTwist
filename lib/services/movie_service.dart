import 'package:dio/dio.dart';

import '/models/movie.dart';

class MovieService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  static const String _accessToken = String.fromEnvironment(
    'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxOGZlYWVmNDBjNDViNmViNDc4ZjJlNThiMmMyMjM3YSIsIm5iZiI6MTc5NzI4MDM1MC4yNTUsInN1YiI6IjZiMjA1MjVlNzIwZGRiYTQ2MGJmYjI4MCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.oJ4VJhgGbNjZT5uIeq7ENrDcXqjQM0SoWiIev6WZfYY',
  );
  static bool get hasAccessToken => _accessToken.isNotEmpty;

  final Dio _dio;

  MovieService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: _baseUrl,
              headers: {
                'Authorization': 'Bearer $_accessToken',
                'Accept': 'application/json',
              },
            ),
          );

  Future<List<Movie>> getPopularMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    final response = await _dio.get(
      '/movie/popular',
      queryParameters: {'page': page, 'language': language},
    );

    return _parseMovieList(response.data);
  }

  Future<List<Movie>> getTrendingMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    final response = await _dio.get(
      '/trending/movie/week',
      queryParameters: {'page': page, 'language': language},
    );

    return _parseMovieList(response.data);
  }

  Future<List<Movie>> searchMovies(
    String query, {
    int page = 1,
    String language = 'en-US',
  }) async {
    final response = await _dio.get(
      '/search/movie',
      queryParameters: {
        'query': query,
        'page': page,
        'language': language,
        'include_adult': false,
      },
    );

    return _parseMovieList(response.data);
  }

  Future<Map<String, dynamic>> getMovieDetailsBundle(
    int movieId, {
    String language = 'en-US',
  }) async {
    final response = await _dio.get(
      '/movie/$movieId',
      queryParameters: {
        'append_to_response': 'credits,videos',
        'language': language,
      },
    );

    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Movie> getMovieDetails(
    int movieId, {
    String language = 'en-US',
  }) async {
    final data = await getMovieDetailsBundle(movieId, language: language);

    return Movie.fromJson(data);
  }

  List<Movie> _parseMovieList(dynamic data) {
    final results = data['results'] as List<dynamic>? ?? [];

    return results.map((movie) {
      return Movie.fromJson(movie as Map<String, dynamic>);
    }).toList();
  }
}
