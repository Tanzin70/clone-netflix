import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewModel/download_viewmodel.dart';

class DownloadScreen extends StatelessWidget {
  const DownloadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final downloads = context.watch<DownloadViewModel>().downloads;
    return Scaffold(
      appBar: AppBar(title: Text("Downloads")),
      body: downloads.isEmpty
          ? Center(child: Text("No Downloads Yet!!!"))
          : ListView.builder(
              padding: EdgeInsets.all(15),
              itemCount: downloads.length,
              itemBuilder: (context, index) {
                final movie = downloads[index];
                return Card(
                  color: Color.fromARGB(255, 63, 62, 62),
                  margin: EdgeInsets.all(15),
                  child: SizedBox(
                    height: 120,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.network(
                          'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            movie.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Icon(Icons.check_circle, color: Colors.green),
                        IconButton(
                          onPressed: () {
                            context.read<DownloadViewModel>().removeMovie(
                              index,
                            );
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Color.fromRGBO(229, 9, 20, 1.0),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
