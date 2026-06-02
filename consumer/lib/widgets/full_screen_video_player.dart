import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideoPlayer extends StatefulWidget {
  final String videoUrl;

  const FullScreenVideoPlayer({super.key, required this.videoUrl});

  @override
  _FullScreenVideoPlayerState createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // _controller = VideoPlayerController.networkUrl(
    //   Uri.parse(widget.videoUrl),
    //   videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    // )
    //   ..initialize().then((_) {
    //     setState(() {}); // Ensure the first frame is shown after initialization
    //     _controller.play(); // ✅ Auto-play when initialized
    //     _controller.addListener(() {
    //       if (!_controller.value.isPlaying && _controller.value.position >= _controller.value.duration) {
    //         _controller.seekTo(Duration.zero);
    //         _controller.pause();
    //         setState(() {});
    //       }
    //     });
    //   });
    // _controller.setLooping(false);
    _initVideo();
  }

  Future<void> _initVideo() async {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );

    try {
      await _controller.initialize(); // ✅ wait for init
      setState(() {});                // show first frame

      _controller.setLooping(false);
      await _controller.play();       // ✅ autoplay only after init

      _controller.addListener(() {
        if (!_controller.value.isPlaying &&
            _controller.value.position >= _controller.value.duration) {
          _controller.seekTo(Duration.zero);
          _controller.pause();
          setState(() {});
        }

        // ✅ debug logs (important for iOS release issues)
        if (_controller.value.hasError) {
          debugPrint("VIDEO ERROR: ${_controller.value.errorDescription}");
        }
      });
    } catch (e) {
      debugPrint("Video init failed: $e");
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose of the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: _controller.value.isInitialized
                ? AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: ValueListenableBuilder<VideoPlayerValue>(
                valueListenable: _controller,
                builder: (context, value, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      VideoPlayer(_controller),

                      // Loader only when buffering + playing
                      if (value.isBuffering && value.isPlaying)
                        const CircularProgressIndicator(color: Colors.white),
                    ],
                  );
                },
              ),
            )
                : const CircularProgressIndicator(color: Colors.white),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          if (_controller.value.isInitialized)
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      _controller.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_controller.value.isPlaying) {
                          _controller.pause();
                        } else {
                          _controller.play();
                        }
                      });
                    },
                  ),
                  ValueListenableBuilder(
                    valueListenable: _controller, // Listen to controller changes
                    builder: (context, VideoPlayerValue value, child) {
                      return Text(
                        _formatDuration(value.position),
                        style: const TextStyle(color: Colors.white),
                      );
                    },
                  ),
                  const Text(" / ", style: TextStyle(color: Colors.white)),
                  Text(
                    _formatDuration(_controller.value.duration),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    return duration.toString().split('.').first.padLeft(8, "0");
  }
}
