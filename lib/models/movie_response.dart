import 'movie.dart';

class MovieResponse {
  final List<Movie> search;
  final String totalResults;
  final String response;
  final String? error;

  MovieResponse({
    required this.search,
    required this.totalResults,
    required this.response,
    this.error,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      search: (json['Search'] as List<dynamic>?)
              ?.map((movie) => Movie.fromJson(movie))
              .toList() ??
          [],
      totalResults: json['totalResults'] ?? '0',
      response: json['Response'] ?? 'False',
      error: json['Error'],
    );
  }

  bool get isSuccess => response == 'True';
  bool get hasError => error != null;
}
