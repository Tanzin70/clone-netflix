import 'dart:async';
import 'package:clone_netflix/views/moviedetailedscreem.dart';
import 'package:flutter/material.dart';
import '../model/movie_model.dart';

class ImgSlider extends StatefulWidget {
  final List<MovieModel> movies;
  const ImgSlider({super.key, required this.movies});

  @override
  State<ImgSlider> createState() => _ImgSliderState();
}

class _ImgSliderState extends State<ImgSlider> {
  final PageController pagecntrl = PageController();
  int currentPage = 0;
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 5), (timer) {
      if (currentPage < widget.movies.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      pagecntrl.animateToPage(
        currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 450,
      child: PageView.builder(
        controller: pagecntrl,
        itemCount: widget.movies.length,
        itemBuilder: (context, index) {
          final movie = widget.movies[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MovieDetailScreen(movieId: movie.id),
                ),
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      'https://image.tmdb.org/t/p/w500${widget.movies[index].backdropPath}',
                      fit: BoxFit.cover,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          movie.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Action  -  Comedey  -  Drama",
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton.icon(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.white,
                                ),
                              ),
                              onPressed: () {},
                              icon: Icon(Icons.play_arrow, color: Colors.black),
                              label: Text(
                                "Play",
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            SizedBox(width: 15),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.white, width: 2),
                              ),
                              onPressed: () {},
                              icon: Icon(Icons.add, color: Colors.white),
                              label: Text(
                                "My List",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
