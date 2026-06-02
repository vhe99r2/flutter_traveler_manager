import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tmo/core/constant/images.dart';
import '../../../../core/extension/color_code_extension.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String audioUrl;
  final String playIcon;
  final String pauseIcon;
  final double iconSize;
  final Color iconColor;
  final double textSize;
  final Color textColor;
  final Widget? leading;


  const AudioPlayerWidget({
    super.key,
    required this.audioUrl,
    this.playIcon = kPalayIcon,
    this.pauseIcon = kPauseIcon,
    this.iconSize = 40.0,
    this.iconColor = Colors.black,
    this.textSize = 18.0,
    this.textColor = const Color(0xFF235DE3),
    this.leading,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  late final AudioPlayer _audioPlayer;
  final List<StreamSubscription> _subscriptions = [];
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isLoading = true;
  bool _hasError = false;
  bool _isSeeking = false;

  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();
    if(widget.audioUrl.isEmpty) {
      _hasError = true;
      _isLoading = false;
    } else {
      _audioPlayer.setSource(UrlSource(widget.audioUrl)).then((_) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _hasError = true;
            _isLoading = false;
          });
        }
      });

      _subscriptions.add(_audioPlayer.onDurationChanged.listen((newDuration) {
        if (mounted) {
          setState(() {
            _duration = newDuration;
          });
        }
      }));

      _subscriptions.add(_audioPlayer.onPositionChanged.listen((newPosition) {
        if (!_isSeeking && mounted) {
          setState(() {
            _position = newPosition;
          });
        }
      }));

      _subscriptions.add(_audioPlayer.onPlayerComplete.listen((_) {
        if (mounted) {
          setState(() {
            _isPlaying = false;
            _position = Duration.zero;
          });
        }
      }));

      _subscriptions.add(_audioPlayer.onPlayerStateChanged.listen((state) {
        if (mounted) {
          setState(() {
            _isPlaying = state == PlayerState.playing;
          });
        }
      }));
    }
  }


  @override
  void dispose() {
    for (var subscription in _subscriptions) {
      subscription.cancel();
    }
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return '${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}';
  }


  bool _isAudioLink(String url) {
    final audioExtensions = ['.mp3', '.wav', '.aac', '.ogg', '.m4a'];
    // Remove query parameters if present
    final cleanUrl = url.split('?').first.toLowerCase();
    return audioExtensions.any((ext) => cleanUrl.endsWith(ext));
  }


  @override
  Widget build(BuildContext context) {
    if (!_isAudioLink(widget.audioUrl)) {
      return widget.leading != null
          ? Center(child: widget.leading!)
          : const SizedBox.shrink();
    }
    if (_hasError) return Center(child: Text("error_loading_audio".tr()));
    if (_isLoading) return const Center(child: CircularProgressIndicator());

    final sliderValue = _position.inSeconds
        .toDouble()
        .clamp(0.0, _duration.inSeconds.toDouble());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Progress Slider
        Slider(
          value: sliderValue,
          onChanged: (value) {
            setState(() {
              _isSeeking = true;
              _position = Duration(seconds: value.toInt());
            });
          },
          onChangeEnd: (value) async {
            await _audioPlayer.seek(Duration(seconds: value.toInt()));
            if (mounted) {
              setState(() {
                _isSeeking = false;
              });
            }
          },
          min: 0.0,
          max: _duration.inSeconds.toDouble().clamp(1.0, double.infinity),
          activeColor: HexColor.fromHex("#235de3"),
          inactiveColor: Colors.grey,
          thumbColor: Theme.of(context).colorScheme.onSurface,
        ),

        // Duration Texts Row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(_position),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: widget.textSize,
                      fontWeight: FontWeight.bold,
                      color: widget.textColor,
                    ),
              ),
              Text(
                _formatDuration(_duration),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: widget.textSize,
                      fontWeight: FontWeight.bold,
                      color: widget.textColor,
                    ),
              ),
            ],
          ),
        ),
        widget.leading != null
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            widget.leading!,
            const SizedBox(width: 30),
            Padding(
              padding: const EdgeInsets.only(right: 65.0),
              child: IconButton(
                icon: SvgPicture.asset(
                  _isPlaying ? widget.pauseIcon : widget.playIcon,
                  width: widget.iconSize,
                  height: widget.iconSize,
                  color: widget.iconColor,
                ),
                onPressed: () async {
                  if (_isPlaying) {
                    await _audioPlayer.pause();
                  } else {
                    if (_position >= _duration || _position == Duration.zero) {
                      await _audioPlayer.play(UrlSource(widget.audioUrl));
                    } else {
                      await _audioPlayer.resume();
                    }
                  }
                },
              ),
            ),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: SvgPicture.asset(
                _isPlaying ? widget.pauseIcon : widget.playIcon,
                width: widget.iconSize,
                height: widget.iconSize,
                color: widget.iconColor,
              ),
              onPressed: () async {
                if (_isPlaying) {
                  await _audioPlayer.pause();
                } else {
                  if (_position >= _duration || _position == Duration.zero) {
                    await _audioPlayer.play(UrlSource(widget.audioUrl));
                  } else {
                    await _audioPlayer.resume();
                  }
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
