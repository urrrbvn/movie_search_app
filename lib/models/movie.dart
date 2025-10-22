class Movie {
  final String imdbID;
  final String title;
  final String? poster;
  final String? plot;
  final String? year;
  final String? rated;
  final String? genre;
  final String? director;
  final String? actors;
  final String? runtime;
  final String? imdbRating;
  final String? imdbVotes;
  final String? type;

  Movie({
    required this.imdbID,
    required this.title,
    this.poster,
    this.plot,
    this.year,
    this.rated,
    this.genre,
    this.director,
    this.actors,
    this.runtime,
    this.imdbRating,
    this.imdbVotes,
    this.type,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      imdbID: json['imdbID'] ?? '',
      title: json['Title'] ?? 'Unknown',
      poster: json['Poster'],
      plot: json['Plot'],
      year: json['Year'],
      rated: json['Rated'],
      genre: json['Genre'],
      director: json['Director'],
      actors: json['Actors'],
      runtime: json['Runtime'],
      imdbRating: json['imdbRating'],
      imdbVotes: json['imdbVotes'],
      type: json['Type'],
    );
  }

  String get posterUrl {
    if (poster == null || poster == 'N/A') return '';
    return poster!;
  }

  String get displayYear {
    if (year == null || year == 'N/A') return '';
    return year!;
  }

  double get rating {
    if (imdbRating == null || imdbRating == 'N/A') return 0.0;
    try {
      return double.parse(imdbRating!);
    } catch (e) {
      return 0.0;
    }
  }

  String get displayGenre {
    if (genre == null || genre == 'N/A') return '';
    return genre!;
  }

  String get displayDirector {
    if (director == null || director == 'N/A') return '';
    return director!;
  }

  String get displayActors {
    if (actors == null || actors == 'N/A') return '';
    return actors!;
  }
}
