import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  // 🔹 Singleton
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;

  AudioService._internal() {
    init();
  }

  final AudioPlayer _player = AudioPlayer();

  bool _isPlaying = false;
  String? _currentUrl;

  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // 🔹 Streams (UI can listen)
  final ValueNotifier<bool> isPlaying = ValueNotifier(false);
  final ValueNotifier<Duration> duration = ValueNotifier(Duration.zero);
  final ValueNotifier<Duration> position = ValueNotifier(Duration.zero);
  final ValueNotifier<bool> isLoading = ValueNotifier(false);
  final ValueNotifier<bool> hasError = ValueNotifier(false);

  // 🔥 INIT
  void init() {
    _player.onDurationChanged.listen((d) {
      duration.value = d;
    });

    _player.onPositionChanged.listen((p) {
      position.value = p;
    });

    _player.onPlayerStateChanged.listen((state) {
      _isPlaying = state == PlayerState.playing;
      isPlaying.value = _isPlaying;
    });

    _player.onPlayerComplete.listen((_) {
      isPlaying.value = false;
      position.value = Duration.zero;
      _player.stop();
    });
  }

  // 🔥 VALIDATION
  bool _isValidUrl(String? url) {
    if (url == null || url.trim().isEmpty) return false;
    final uri = Uri.tryParse(url);
    return uri != null && uri.hasAbsolutePath;
  }

  // 🔥 PLAY
  Future<void> play(String url) async {
    if (!_isValidUrl(url)) {
      hasError.value = true;
      return;
    }

    try {
      hasError.value = false;
      isLoading.value = true;

      // If paused and the URL is the same, just resume.
      if (_player.state == PlayerState.paused && _currentUrl == url) {
        await _player.resume();
      } else {
        // Otherwise (new URL or stopped/completed), play from scratch
        await _player.stop();
        await _player.play(UrlSource(url));
        _currentUrl = url;
      }

      isLoading.value = false;
    } catch (e) {
      debugPrint("Audio error: $e");
      hasError.value = true;
      isLoading.value = false;
    }
  }

  // 🔥 PAUSE
  Future<void> pause() async {
    await _player.pause();
  }

  // 🔥 STOP
  Future<void> stop() async {
    await _player.stop();
    position.value = Duration.zero;
    isPlaying.value = false;
  }

  // 🔥 SEEK
  Future<void> seek(Duration d) async {
    if (duration.value.inSeconds <= 0) return;
    try {
      await _player.seek(d).timeout(const Duration(seconds: 5));
    } catch (e) {
      debugPrint("Audio seek error: $e");
    }
  }

  // 🔥 TOGGLE
  Future<void> toggle(String url) async {
    if (_isPlaying) {
      await pause();
    } else {
      await play(url);
    }
  }

  void dispose() {
    _player.dispose();
  }
}