import 'package:flutter/material.dart';
import '../service/apiservice.dart';
import '../model/movie_model.dart';

class HomeViewModel extends ChangeNotifier {
  ApiService apiservice = ApiService();
  bool isLoading = true;
  List<MovieModel> imgSlider = [];
  List<MovieModel> topRatingMovies = [];
  List<MovieModel> upcomingMovies = [];
  List<MovieModel> tvShows = [];

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();
    try {
      imgSlider = await apiservice.movieFetchData();
      topRatingMovies = await apiservice.fetchTopRatedMovies();
      upcomingMovies = await apiservice.fetchUpcomingMovies();
      tvShows = await apiservice.fetchTvShowData();
    } catch (e) {
      print('Error to load movieList:$e'.toString());
    }
    isLoading = false;
    notifyListeners();
  }
}
