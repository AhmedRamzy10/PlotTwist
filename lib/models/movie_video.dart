class MovieVideo {
  final String id;
  final String name;
  final String key;
  final String site;
  final String type;
  final bool official;

  const MovieVideo({
    required this.id,
    required this.name,
    required this.key,
    required this.site,
    required this.type,
    required this.official,
  });

  factory MovieVideo.fromJson(Map<String, dynamic> json) {
    return MovieVideo(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Untitled video',
      key: json['key'] as String? ?? '',
      site: json['site'] as String? ?? '',
      type: json['type'] as String? ?? '',
      official: json['official'] as bool? ?? false,
    );
  }

  String? get youtubeUrl {
    if (site != 'YouTube' || key.isEmpty) return null;

    return 'https://www.youtube.com/watch?v=$key';
  }
}
