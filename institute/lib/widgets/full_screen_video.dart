import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideo extends StatefulWidget {
  final String videoUrl;

  const FullScreenVideo({super.key, required this.videoUrl});

  @override
  _FullScreenVideoState createState() => _FullScreenVideoState();
}

class _FullScreenVideoState extends State<FullScreenVideo> {
  late VideoPlayerController _controller;
  bool _isPlaying = true;
  bool _showControls = true;
  bool _isVideoEnded = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      })
      ..addListener(() {
        final pos = _controller.value.position;
        final dur = _controller.value.duration;

        if (dur.inMilliseconds > 0 &&
            pos >= dur &&
            !_controller.value.isPlaying) {
          // ✅ Video ended
          setState(() {
            _isVideoEnded = true;
            _isPlaying = false;
          });
        } else {
          // ✅ Update only while playing/paused, not when ended
          if (!_isVideoEnded) {
            setState(() {
              _isPlaying = _controller.value.isPlaying;
            });
          }
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_isVideoEnded) {
      // Restart from beginning if ended
      _controller.seekTo(Duration.zero);
      _controller.play();
      setState(() {
        _isVideoEnded = false;
        _isPlaying = true;
      });
    } else {
      setState(() {
        if (_controller.value.isPlaying) {
          _controller.pause();
          _isPlaying = false;
        } else {
          _controller.play();
          _isPlaying = true;
        }
      });
    }
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    if (duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    } else {
      return '$minutes:$seconds';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        child: Stack(
          children: [
            // Video player
            Center(
              child: _controller.value.isInitialized
                  ? Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(bottom: 80), // space for controls
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
              )
                  : const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),

            // Close button (top right)
            if (_showControls)
              Positioned(
                top: 40,
                right: 20,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

            // Bottom control bar
            if (_showControls && _controller.value.isInitialized)
              Positioned(
                bottom: 20,
                left: 10,
                right: 10,
                child: Row(
                  children: [
                    // Play / Pause button
                    IconButton(
                      icon: Icon(
                        // ✅ Show play if ended, otherwise normal toggle
                        _isVideoEnded
                            ? Icons.play_arrow
                            : (_isPlaying ? Icons.pause : Icons.play_arrow),
                        color: Colors.white,
                        size: 28,
                      ),
                      onPressed: _togglePlayPause,
                    ),

                    // Current time
                    Text(
                      _formatDuration(_controller.value.position),
                      style: const TextStyle(color: Colors.white),
                    ),

                    const SizedBox(width: 10),

                    // Progress bar
                    Expanded(
                      child: VideoProgressIndicator(
                        _controller,
                        allowScrubbing: true,
                        colors: const VideoProgressColors(
                          playedColor: Colors.red,
                          bufferedColor: Colors.grey,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Total duration
                    Text(
                      _formatDuration(_controller.value.duration),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

            // Loading indicator (only while buffering, not at end)
            if (_controller.value.isBuffering && !_isVideoEnded)
              const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
          ],
        ),
      ),
    );
  }
}
