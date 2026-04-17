import 'package:flutter/material.dart';
import 'package:task_2/video_item.dart';

class ListOfVideos extends StatelessWidget {
  ListOfVideos({super.key});

  final List<String> videos = [
    "assets/1.mp4",
    "assets/2.mp4",
    "assets/1.mp4",
    "assets/2.mp4",
    "assets/1.mp4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Videos")),
      body: ListView.builder(
        itemCount: videos.length,
        itemBuilder: (context, index) {
          return VideoItem(url: videos[index]);
        },
      ),
    );
  }
}
