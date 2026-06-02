import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ModelViewerWidget extends StatefulWidget {
  final String modelUrl;

  const ModelViewerWidget({required this.modelUrl});

  @override
  _ModelViewerWidgetState createState() => _ModelViewerWidgetState();
}

class _ModelViewerWidgetState extends State<ModelViewerWidget> {
  String? localModelPath;

  @override
  void initState() {
    super.initState();
    loadModel(widget.modelUrl);
  }

  @override
  void didUpdateWidget(covariant ModelViewerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.modelUrl != widget.modelUrl) {
      // The modelUrl has changed, reload the model
      setState(() {
        localModelPath = null; // Reset the local path
      });
      loadModel(widget.modelUrl);
    }
  }

  // Method to reset and reload the model
  void reloadModel(String newUrl) {
    setState(() {
      localModelPath = null; // Reset the current model path
    });
    loadModel(newUrl); // Reload the model
  }

  String _getFileName(String url) {
    try {
      // Parse the URL and get the path
      final uri = Uri.parse(url);
      final path = uri.path;

      // Split the path by '/' and get the last segment
      final segments = path.split('/');
      final fileName = segments.last;

      // Remove any query parameters if present
      return fileName.split('?').first;
    } catch (e) {
      print('Error parsing URL: $e');
      // Fallback: generate a unique filename
      return 'model_${DateTime.now().millisecondsSinceEpoch}.glb';
    }
  }
  Future<void> loadModel(String url) async {
    try {
      final fileName = _getFileName(url);
      final directory = await getApplicationSupportDirectory();
      final folderPath = '${directory.path}/.tmo_cache';
      final folder = Directory(folderPath);

      if (!await folder.exists()) {
        await folder.create(recursive: true);
      }

      final filePath = '$folderPath/$fileName';

      if (await File(filePath).exists()) {
        setState(() {
          localModelPath = filePath;
        });
        print("Model loaded from local storage.");
      } else {
        await Dio().download(url, filePath);
        setState(() {
          localModelPath = filePath;
        });
        print("Model downloaded and saved locally.");
      }
    } catch (e) {
      print("Error loading model: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return localModelPath == null
        ? Center(child: CircularProgressIndicator())
        : Flutter3DViewer(
            src: 'file://$localModelPath',
            activeGestureInterceptor: false,
            progressBarColor: Colors.orange,
            enableTouch: true,
            onProgress: (double progressValue) {
              debugPrint('Model loading progress : $progressValue');
            },
            onLoad: (String modelAddress) {
              debugPrint('Model loaded: $modelAddress');
            },
            onError: (String error) {
              debugPrint('Model failed to load: $error');
            },
          );
  }
}
