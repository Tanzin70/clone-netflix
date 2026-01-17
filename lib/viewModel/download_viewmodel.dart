import 'package:flutter/material.dart';
import '../model/downloadmovie_model.dart';

class DownloadViewModel extends ChangeNotifier {
  final List<DownloadMovieModel> _downloads = [];
  List<DownloadMovieModel> get downloads => _downloads;
  void addMovie(DownloadMovieModel movie) {
    if (_downloads.any((m) => m.title == movie.title)) return;
    _downloads.add(movie);
    notifyListeners();
  }

  void removeMovie(int index) {
    _downloads.removeAt(index);
    notifyListeners();
  }
}
