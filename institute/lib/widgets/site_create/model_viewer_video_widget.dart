import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/widgets/site_create/full_screen_video_player.dart';
import 'dart:io';

import 'package:video_player/video_player.dart';

import '../../features/sites/site_select_media/presentation/widgets/custom_visibility_detector.dart';

class ModelViewerVideoWidget extends StatefulWidget {
  final String modelUrl;
  final VoidCallback onTap;
  final double widgetHeight;

  const ModelViewerVideoWidget(
      {super.key,
      required this.modelUrl,
      required this.onTap,
      required this.widgetHeight});

  @override
  _ModelViewerWidgetState createState() => _ModelViewerWidgetState();
}

class _ModelViewerWidgetState extends State<ModelViewerVideoWidget> {
  late VideoPlayerController _videoPlayerController;
  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.modelUrl), // Replace with your video URL
    )..initialize().then((_) {
      setState(() {});
      _videoPlayerController.play(); // Update the UI once the video is loaded
      });
    _videoPlayerController.setLooping(true);

    _videoPlayerController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(covariant ModelViewerVideoWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  void _onVisibilityChanged(bool isVisible) {
    if (isVisible) {
      _videoPlayerController.pause();
    } else {
      _videoPlayerController.pause();
    }
    //widget.onTap();
    //setState(() {});
  }

  @override
  void dispose() {
    _videoPlayerController.pause();
    _videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.modelUrl == null
        ? const Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(20.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomVisibilityDetector(
                  onVisibilityChanged: _onVisibilityChanged,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double maxHeight =
                          MediaQuery.of(context).size.width * 0.4;
                      double maxWidth = MediaQuery.of(context).size.width;
                      return ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: maxWidth,
                          maxHeight: maxHeight, // Set the height constraint
                        ),
                        child: AspectRatio(
                          aspectRatio: _videoPlayerController.value.aspectRatio,
                          child: VideoPlayer(_videoPlayerController),
                        ),
                      );
                    },
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (widget.widgetHeight > 300) {
                      _videoPlayerController.value.isPlaying
                          ? _videoPlayerController.pause()
                          : _videoPlayerController.play();
                      widget.onTap();
                    } else {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              FullScreenVideoPlayer(videoUrl: widget.modelUrl),
                        ),
                      );
                    }
                  },
                  child: AnimatedOpacity(
                    opacity: _videoPlayerController.value.isPlaying ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      _videoPlayerController.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      size: 80,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
