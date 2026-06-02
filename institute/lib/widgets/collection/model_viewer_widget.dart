import 'dart:math';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:skeletonizer/skeletonizer.dart';

class ModelViewerWidget extends StatefulWidget {
  String modelUrl;

  ModelViewerWidget({super.key, required this.modelUrl});

  @override
  _ModelViewerWidgetState createState() => _ModelViewerWidgetState();
}

class _ModelViewerWidgetState extends State<ModelViewerWidget> {
  final Dio _dio = Dio(); // ✅ reuse instance
  CancelToken? _cancelToken;

  String? localModelPath;
  bool _isLoading = true;
  bool _hasError = false;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _loadModel(widget.modelUrl);
  }

  @override
  void didUpdateWidget(covariant ModelViewerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.modelUrl != widget.modelUrl) {
      _resetAndReload(widget.modelUrl);
    }
  }

  void _resetAndReload(String url) {
    _cancelToken?.cancel();
    localModelPath = null;
    _loadModel(url);
  }

  /// 🔥 MAIN LOADER
  Future<void> _loadModel(String url) async {
    try {
      final file = await _getLocalFile(url);

      if (await _isValidFile(file)) {
        _setLoaded(file.path);
        return;
      }

      await _downloadModel(url, file);

      if (await _isValidFile(file)) {
        _setLoaded(file.path);
      } else {
        throw Exception("Invalid file after download");
      }
    } catch (e) {
      _setError(e);
    }
  }

  /// 🔥 FILE HELPERS
  Future<File> _getLocalFile(String url) async {
    final dir = await getApplicationSupportDirectory();
    final fileName = _getFileName(url);
    return File('${dir.path}/$fileName');
  }

  Future<bool> _isValidFile(File file) async {
    return await file.exists() && await file.length() > 1024;
  }

  void _setLoaded(String path) {
    if (!mounted) return;
    setState(() {
      localModelPath = path;
      _isLoading = false;
      _hasError = false;
    });
  }

  void _setError(Object e) {
    debugPrint("❌ Error: $e");
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _hasError = true;
    });
  }

  /// 🔥 DOWNLOAD OPTIMIZED
  Future<void> _downloadModel(String url, File file) async {
    _cancelToken = CancelToken();

    setState(() {
      _isLoading = true;
      _progress = 0;
    });

    int lastProgress = 0;

    await _dio.download(
      url,
      file.path,
      cancelToken: _cancelToken,
      options: Options(
        receiveTimeout: const Duration(minutes: 10),
      ),
      onReceiveProgress: (received, total) {
        if (total <= 0) return;

        final progress = (received / total * 100).toInt();

        if (progress != lastProgress) {
          lastProgress = progress;

          if (mounted) {
            setState(() {
              _progress = progress / 100;
            });
          }
        }
      },
    );
  }

  /// 🔥 FILE NAME CLEANER
  String _getFileName(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.pathSegments.last.split('?').first;
    } catch (_) {
      return 'model_${DateTime.now().millisecondsSinceEpoch}.glb';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Container(
          width: double.infinity,
          height: 120,
          color: Colors.white,
        ),
      );
    }

    if (_hasError) {
      return const Center(child: Text("Failed to load model"));
    }

    return Flutter3DViewer(
      src: 'file://$localModelPath',
      activeGestureInterceptor: true,
      enableTouch: true,
      progressBarColor: Colors.orange,
      onProgress: (p) => debugPrint("Loading: $p"),
    );
  }
}

