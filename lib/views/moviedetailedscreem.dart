import 'package:clone_netflix/model/movie_detail.dart';
import 'package:clone_netflix/viewModel/download_viewmodel.dart';
import 'package:flutter/material.dart';
import '../service/apiservice.dart';
import 'package:provider/provider.dart';
import '../model/downloadmovie_model.dart';

class MovieDetailScreen extends StatefulWidget {
  final int movieId;
  final bool isTv;
  const MovieDetailScreen({
    super.key,
    required this.movieId,
    this.isTv = false,
  });

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  ApiService apiservice = ApiService();
  late Future<MovieDetailModel> moviesDetail;
  @override
  void initState() {
    super.initState();
    moviesDetail = widget.isTv
        ? apiservice.fetchTvShowsDetail(widget.movieId)
        : apiservice.movieDetailFetchData(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<MovieDetailModel>(
      future: moviesDetail,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Something Went wrong!!!"));
        }
        if (!snapshot.hasData) {
          return Center(child: Text("NO Data"));
        }
        final movie = snapshot.data!;
        return Scaffold(
          appBar: AppBar(title: Text(movie.title)),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(15),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      'https://image.tmdb.org/t/p/w500${movie.backdropPath}',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            movie.releaseData,
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(width: 10),
                          Text(
                            movie.originalLanguage,
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(width: 10),
                          Text(
                            movie.voteAverage.toString(),
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text(
                        movie.overview,
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: Icon(Icons.play_arrow),
                            label: Text("Play"),
                          ),
                          SizedBox(width: 20),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<DownloadViewModel>().addMovie(
                                DownloadMovieModel(
                                  title: movie.title,
                                  posterPath: movie.posterPath,
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Download completed"),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            icon: Icon(Icons.download),
                            label: Text("Download"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
