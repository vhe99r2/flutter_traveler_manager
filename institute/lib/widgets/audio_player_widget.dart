
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart'; // Ensure correct import
import '../../../../core/extension/color_code_extension.dart';
import '../core/constant/images.dart';
import '../core/services/audio_service.dart';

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
  // Use GetIt.instance (fixed typo)
  final service = GetIt.instance<AudioService>();

  @override
  void dispose() {
    // CRITICAL: Stop the audio or reset the service listeners when the widget is removed
    // This prevents the "setState after dispose" error from background updates.
    service.stop();
    super.dispose();
  }

  String _format(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return '${twoDigits(d.inMinutes.remainder(60))}:${twoDigits(d.inSeconds.remainder(60))}';
  }

  bool _isAudioLink(String url) {
    if (url.trim().isEmpty) return false;
    final uri = Uri.tryParse(url);
    return uri != null && uri.hasAbsolutePath;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAudioLink(widget.audioUrl)) {
      return widget.leading ?? const SizedBox.shrink();
    }

    return ValueListenableBuilder<bool>(
      valueListenable: service.isLoading,
      builder: (_, isLoading, __) {
        if (isLoading) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                const SizedBox(width: 20),
              ],
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
            ],
          );
        }

        return ValueListenableBuilder<bool>(
          valueListenable: service.hasError,
          builder: (_, hasError, __) {
            if (hasError) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.leading != null) ...[
                    widget.leading!,
                    const SizedBox(width: 20),
                  ],
                  Text("error_loading_audio".tr()),
                ],
              );
            }

            return Column(
              children: [
                /// 🔥 SLIDER
                ValueListenableBuilder<Duration>(
                  valueListenable: service.position,
                  builder: (_, position, __) {
                    return ValueListenableBuilder<Duration>(
                      valueListenable: service.duration,
                      builder: (_, duration, __) {
                        final posSec = position.inSeconds.toDouble();
                        final durSec = duration.inSeconds.toDouble();

                        // Use clamp to prevent slider errors if duration is 0
                        final value = posSec.clamp(0.0, durSec > 0 ? durSec : 1.0);

                        return Slider(
                          value: value,
                          min: 0,
                          max: durSec > 0 ? durSec : 1.0,
                          onChanged: durSec > 0 ? (v) {
                            service.seek(Duration(seconds: v.toInt()));
                          } : null,
                          activeColor: HexColor.fromHex("#235de3"),
                          inactiveColor: Colors.grey.shade300,
                        );
                      },
                    );
                  },
                ),

                /// 🔥 TIME TEXT
                ValueListenableBuilder<Duration>(
                  valueListenable: service.position,
                  builder: (_, pos, __) {
                    return ValueListenableBuilder<Duration>(
                      valueListenable: service.duration,
                      builder: (_, dur, __) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(_format(pos), style: TextStyle(fontSize: widget.textSize, color: widget.textColor, fontWeight: FontWeight.bold)),
                              Text(_format(dur), style: TextStyle(fontSize: widget.textSize, color: widget.textColor, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),

                /// 🔥 PLAY BUTTON
                ValueListenableBuilder<bool>(
                  valueListenable: service.isPlaying,
                  builder: (_, isPlaying, __) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.leading != null) ...[
                          widget.leading!,
                          const SizedBox(width: 20),
                        ],
                        IconButton(
                          icon: SvgPicture.asset(
                            isPlaying ? widget.pauseIcon : widget.playIcon,
                            width: widget.iconSize,
                            height: widget.iconSize,
                            color: widget.iconColor,
                          ),
                          onPressed: () {
                            // Check if widget is still in tree before interacting
                            if (mounted) {
                              service.toggle(widget.audioUrl);
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}