import 'package:flutter/material.dart';
import 'package:flutter_application_six/screens/video_list_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      title: 'HD Video Player',
      home: VideoListScreen(),
    );
  }
}
