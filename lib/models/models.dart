class Movie {
  final String id;
  final String title;
  final String imageUrl;
  final String description;
  final List<String> genres;
  final double rating;
  final int year;
  final Map<String, dynamic> metadata;

  Movie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.genres,
    required this.rating,
    required this.year,
    required this.metadata,
  });

  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      genres: List<String>.from(map['genres'] ?? []),
      rating: map['rating']?.toDouble() ?? 0.0,
      year: map['year'] ?? 0,
      metadata: Map<String, dynamic>.from(map['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'description': description,
      'genres': genres,
      'rating': rating,
      'year': year,
      'metadata': metadata,
    };
  }
}

class Serie {
  final String id;
  final String title;
  final String imageUrl;
  final String description;
  final List<String> genres;
  final double rating;
  final int seasons;
  final List<Map<String, dynamic>> episodes;
  final Map<String, dynamic> metadata;

  Serie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.genres,
    required this.rating,
    required this.seasons,
    required this.episodes,
    required this.metadata,
  });

  factory Serie.fromMap(Map<String, dynamic> map) {
    return Serie(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
      genres: List<String>.from(map['genres'] ?? []),
      rating: map['rating']?.toDouble() ?? 0.0,
      seasons: map['seasons'] ?? 0,
      episodes: List<Map<String, dynamic>>.from(map['episodes'] ?? []),
      metadata: Map<String, dynamic>.from(map['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'description': description,
      'genres': genres,
      'rating': rating,
      'seasons': seasons,
      'episodes': episodes,
      'metadata': metadata,
    };
  }
}

class User {
  final String id;
  final String email;
  final String name;
  final List<String> favoriteMovies;
  final List<String> favoriteSeries;
  final Map<String, dynamic> preferences;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.favoriteMovies,
    required this.favoriteSeries,
    required this.preferences,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      favoriteMovies: List<String>.from(map['favoriteMovies'] ?? []),
      favoriteSeries: List<String>.from(map['favoriteSeries'] ?? []),
      preferences: Map<String, dynamic>.from(map['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'favoriteMovies': favoriteMovies,
      'favoriteSeries': favoriteSeries,
      'preferences': preferences,
    };
  }
}