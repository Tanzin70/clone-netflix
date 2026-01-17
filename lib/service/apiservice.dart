import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/movie_model.dart';
import '../model/movie_detail.dart';

class ApiService {
  final String baseUrl = 'https://api.themoviedb.org/3';
  final String apiKey = '1dbb22bbbd31663f413e44d3741d92ce';

  Future<List<MovieModel>> movieFetchData() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }

  Future<MovieDetailModel> movieDetailFetchData(int movieId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/$movieId?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MovieDetailModel.fromJson(data);
    } else {
      throw Exception("Failed to load movie details");
    }
  }

  Future<List<MovieModel>> fetchTopRatedMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/top_rated?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }

  Future<List<MovieModel>> fetchUpcomingMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/upcoming?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }

  Future<List<MovieModel>> fetchTvShowData() async {
    final response = await http.get(
      Uri.parse('$baseUrl/tv/popular?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load TV showss!!');
    }
  }

  Future<List<MovieModel>> fetchSearchMovies(String text) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search/movie?api_key=$apiKey&query=$text'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List results = data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    } else {
      throw Exception("Search Failed!!!");
    }
  }

  Future<MovieDetailModel> fetchTvShowsDetail(int tvId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/tv/$tvId?api_key=$apiKey'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MovieDetailModel.fromJson(data);
    } else {
      throw Exception("Failed to load TV details");
    }
  }
}
