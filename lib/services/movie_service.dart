import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/movie_response.dart';
import '../models/movie.dart';

/// Сервис для работы с OMDB API
/// Обеспечивает поиск фильмов и получение детальной информации
class MovieService {
  static const String baseUrl = 'http://www.omdbapi.com';
  static const String apiKey = '95e8e591';

  /// Поиск фильмов по названию
  static Future<MovieResponse> searchMovies(String query,
      {int page = 1}) async {
    final url =
        Uri.parse('$baseUrl/?apikey=$apiKey&s=$query&page=$page&type=movie');

    if (kDebugMode) {
      print('🔍 Making request to: $url');
    }

    try {
      final response = await http.get(url);

      if (kDebugMode) {
        print('📡 Response status: ${response.statusCode}');
        print('📄 Response headers: ${response.headers}');
        print('📝 Response body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return MovieResponse.fromJson(data);
      } else {
        if (kDebugMode) {
          print('❌ Server error: ${response.statusCode}');
          print('❌ Error body: ${response.body}');
        }
        throw Exception(
            'Failed to load movies: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('💥 Network error: $e');
      }
      throw Exception('Network error: $e');
    }
  }

  /// Получение популярных фильмов (эмуляция через жанры)
  static Future<MovieResponse> getPopularMovies({int page = 1}) async {
    final popularQueries = ['action', 'comedy', 'drama', 'horror', 'romance'];
    final query = popularQueries[(page - 1) % popularQueries.length];

    return searchMovies(query, page: page);
  }

  /// Получение детальной информации о фильме по IMDb ID
  static Future<Movie> getMovieDetails(String imdbID) async {
    final url = Uri.parse('$baseUrl/?apikey=$apiKey&i=$imdbID&plot=full');

    if (kDebugMode) {
      print('🔍 Making request to: $url');
    }

    try {
      final response = await http.get(url);

      if (kDebugMode) {
        print('📡 Response status: ${response.statusCode}');
        print('📄 Response headers: ${response.headers}');
        print('📝 Response body: ${response.body}');
      }

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Movie.fromJson(data);
      } else {
        if (kDebugMode) {
          print('❌ Server error: ${response.statusCode}');
          print('❌ Error body: ${response.body}');
        }
        throw Exception(
            'Failed to load movie details: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('💥 Network error: $e');
      }
      throw Exception('Network error: $e');
    }
  }
}
