class MinimumSystemRequirements {
  final String os;
  final String processor;
  final String memory;
  final String graphics;
  final String storage;

  MinimumSystemRequirements({
    required this.os,
    required this.processor,
    required this.memory,
    required this.graphics,
    required this.storage,
  });

  factory MinimumSystemRequirements.fromJson(Map<String, dynamic>? json) {
    return MinimumSystemRequirements(
      os: json?['os'] ?? 'N/A',
      processor: json?['processor'] ?? 'N/A',
      memory: json?['memory'] ?? 'N/A',
      graphics: json?['graphics'] ?? 'N/A',
      storage: json?['storage'] ?? 'N/A',
    );
  }
}

class Screenshot {
  final int id;
  final String image;

  Screenshot({required this.id, required this.image});

  factory Screenshot.fromJson(Map<String, dynamic> json) {
    return Screenshot(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
    );
  }
}

class DetailGame {
  final int id;
  final String title;
  final String thumbnail;
  final String status;
  final String short_description;
  final String description;
  final String game_url;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String release_date;
  final String freetogame_profile_url;
  final MinimumSystemRequirements minimum_system_requirements;
  final List<Screenshot> screenshots;

  DetailGame({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.status,
    required this.short_description,
    required this.description,
    required this.game_url,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.developer,
    required this.release_date,
    required this.freetogame_profile_url,
    required this.minimum_system_requirements,
    required this.screenshots,
  });

  factory DetailGame.fromJson(Map<String, dynamic> json) {
    return DetailGame(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      status: json['status'] ?? '',
      short_description: json['short_description'] ?? '',
      description: json['description'] ?? 'Tidak ada deskripsi.',
      game_url: json['game_url'] ?? '',
      genre: json['genre'] ?? '',
      platform: json['platform'] ?? '',
      publisher: json['publisher'] ?? '',
      developer: json['developer'] ?? '',
      release_date: json['release_date'] ?? '',
      freetogame_profile_url: json['freetogame_profile_url'] ?? '',
      minimum_system_requirements: MinimumSystemRequirements.fromJson(
        json['minimum_system_requirements'] as Map<String, dynamic>?,
      ),
      screenshots: (json['screenshots'] as List<dynamic>?)
          ?.map((e) => Screenshot.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }
}