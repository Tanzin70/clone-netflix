import 'package:flutter/material.dart';
import '../model/movie_model.dart';
import '../service/apiservice.dart';
import 'moviedetailedscreem.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  ApiService apiService = ApiService();
  List<MovieModel> searchResults = [];

  void searchMovies(String text) async {
    if (text.isEmpty) {
      setState(() => searchResults = []);
      return;
    }

    final results = await apiService.fetchSearchMovies(text);
    setState(() {
      searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              onChanged: searchMovies,
              decoration: InputDecoration(
                hintText: "Search Movies...",
                filled: true,
                fillColor: const Color.fromARGB(255, 83, 81, 81),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                final movie = searchResults[index];
                return ListTile(
                  leading: Image.network(
                    'https://image.tmdb.org/t/p/w200${movie.posterPath}',
                  ),
                  title: Text(movie.title, style: TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MovieDetailScreen(movieId: movie.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
