class Movie {
  final int id;
  final String title;
  final String overview;
  final String? releaseDate;
  final double voteAverage;
  final String? posterPath;
  final String? backdropPath;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.releaseDate,
    required this.voteAverage,
    this.posterPath,
    this.backdropPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? 'Untitled',
      overview: json['overview'] as String? ?? '',
      releaseDate: json['release_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'release_date': releaseDate,
      'vote_average': voteAverage,
      'poster_path': posterPath,
      'backdrop_path': backdropPath,
    };
  }

  String? get posterUrl {
    if (posterPath == null) return null;

    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  String? get backdropUrl {
    if (backdropPath == null) return null;

    return 'https://image.tmdb.org/t/p/w1280$backdropPath';
  }
}
