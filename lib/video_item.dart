import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoItem extends StatefulWidget {
  final String url;

  const VideoItem({super.key, required this.url});

  @override
  State<VideoItem> createState() => _VideoItemState();
}

class _VideoItemState extends State<VideoItem> {
  late VideoPlayerController controller;
  int x = 0;

  @override
  initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.url)
      ..initialize().then((_) {
        setState(() {});
      });

    controller.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void play() {
    if (!controller.value.isPlaying && x == 0) {
      controller.play();
      x = 0;
    } else if (controller.value.isPlaying && x == 0) {
      x = 1;
    } else if (x == 1) {
      x = 0;
    }
    setState(() {});
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: controller.value.isInitialized
          ? InkWell(
              onTap: play,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: controller.value.aspectRatio,
                    child: VideoPlayer(controller),
                  ),
                  if (!controller.value.isPlaying)
                    const Icon(
                      Icons.play_circle,
                      size: 60,
                      color: Colors.white,
                    ),
                  if (x == 1)
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          IconButton(
                            onPressed: () {
                              controller.seekTo(
                                controller.value.position -
                                    const Duration(seconds: 10),
                              );
                            },
                            icon: Icon(
                              Icons.keyboard_double_arrow_left,
                              size: 60,
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              if (controller.value.isPlaying) {
                                controller.pause();
                              } else {
                                controller.play();
                              }
                              setState(() {});
                            },
                            icon: Icon(
                              controller.value.isPlaying
                                  ? Icons.pause_circle
                                  : Icons.play_circle,
                              size: 60,
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              controller.seekTo(
                                controller.value.position +
                                    const Duration(seconds: 10),
                              );
                            },
                            icon: Icon(
                              Icons.keyboard_double_arrow_right,
                              size: 60,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Positioned(
                    bottom: 5,
                    left: 20,
                    child: Text(
                      "${formatDuration(controller.value.position)} ",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  Positioned(
                    bottom: 5,
                    right: 20,
                    child: Text(
                      formatDuration(controller.value.duration),
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
