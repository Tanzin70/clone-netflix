import 'package:clone_netflix/viewModel/home_viewmodel.dart';
import 'package:clone_netflix/views/downloadscreen.dart';
import 'package:clone_netflix/views/searchscreen.dart';
import 'package:clone_netflix/widget/imageslider.dart';
import 'package:flutter/material.dart';
import '../widget/movielist.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeViewModel>().loadData();
  }

  Widget _items(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white),
        color: const Color.fromARGB(255, 62, 61, 61),
      ),
      child: Text(title, style: TextStyle(color: Colors.white)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'NETFLIX',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontSize: 40,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.search, color: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SearchScreen()),
                ),
              ),
              SizedBox(width: 25),
              IconButton(
                icon: Icon(Icons.cast, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              SizedBox(width: 25),
              IconButton(
                icon: Icon(Icons.download, color: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DownloadScreen()),
                ),
              ),
              SizedBox(width: 25),
            ],
          ),
        ],
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      _items("TV Shows"),
                      const SizedBox(width: 30),
                      _items("Movies"),
                      const SizedBox(width: 30),
                      _items("Categories"),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ImgSlider(movies: vm.imgSlider),
                MovieLists(
                  title: "Top Rated Movies",
                  movies: vm.topRatingMovies,
                ),
                MovieLists(title: "Upcoming Movies", movies: vm.upcomingMovies),
                MovieLists(title: "Tv Shows", movies: vm.tvShows),
              ],
            ),
          );
        },
      ),
    );
  }
}
