class CastMember {
  final int id;
  final String name;
  final String character;
  final String? profilePath;
  final int? order;

  const CastMember({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
    this.order,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Unknown',
      character: json['character'] as String? ?? '',
      profilePath: json['profile_path'] as String?,
      order: json['order'] as int?,
    );
  }

  String? get profileUrl {
    if (profilePath == null) return null;

    return 'https://image.tmdb.org/t/p/w185$profilePath';
  }
}
