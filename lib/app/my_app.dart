import 'package:flutter/material.dart';
import 'package:flutter_application_six/screens/video_list_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.black,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.white,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      title: 'HD Video Player',
      home: VideoListScreen(),
    );
  }
}
