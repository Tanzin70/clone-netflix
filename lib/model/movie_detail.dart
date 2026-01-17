class MovieDetailModel{
  final int id;
  final String title;
  final String originalTitle;
  final String originalLanguage;
  final String overview;
  final String posterPath;
  final String releaseData;
  final String backdropPath;
  final double voteAverage;
  final int voteCount;
  final bool video;
  final bool adult;
  MovieDetailModel({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.originalLanguage,
    required this.overview,
    required this.posterPath,
    required this.releaseData,
    required this.backdropPath,
    required this.voteAverage,
    required this.voteCount,
    required this.video,
    required this.adult

  });
  factory MovieDetailModel.fromJson(Map<String, dynamic> json){
    return MovieDetailModel(
      id: json['id'], 
      title: json['title'] ?? json['name'] ?? '', 
      originalTitle: json['original_title'] ?? '', 
      originalLanguage: json['original_language'] ?? '', 
      overview: json['overview']??'', 
      posterPath: json['poster_path'], 
      releaseData: json['release_data']?? 'N/A' ?? json['first_air_date'], 
      backdropPath: json['backdrop_path'] ?? '', 
      voteAverage: json['vote_average'], 
      voteCount: json['vote_count'], 
      video: json['video'] ?? false, 
      adult: json['adult'] ?? false,
      );
  }

}