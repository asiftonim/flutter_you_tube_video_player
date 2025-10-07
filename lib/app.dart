import 'package:flutter/material.dart';
import 'package:you_tube_video_player/you_tube_video/presentations/screens/you_tube_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: YoutubeLinkPlayer(),
    );
  }
}