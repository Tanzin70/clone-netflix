import 'package:clone_netflix/viewModel/download_viewmodel.dart';
import 'package:clone_netflix/viewModel/home_viewmodel.dart';
import 'package:clone_netflix/views/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    MultiProvider(
      providers: [
    ChangeNotifierProvider(
    create: (_) => HomeViewModel()),
    ChangeNotifierProvider(
      create:(_)=>DownloadViewModel()),
    ],
    child: MyApp(),
  ));
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NETFLIX',
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Color.fromRGBO(229, 9, 20, 1.0),
        ),
        home: SplashScreen(),
      

    );
  }

}