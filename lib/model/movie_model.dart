class MovieModel {
  final int id;
  final String title;
  final String posterPath;
  final bool adult;
  final String backdropPath;
  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.adult,
    required this.backdropPath,
  });
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'] ?? json['name'] ?? '',
      posterPath: json['poster_path'] ?? '',
      adult: json['adult'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
    );
  }
}
