import 'dart:async';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class MarkerLoaderHelper {
  /// Fetches multiple images in parallel using a background isolate.
  static Future<Map<String, Uint8List?>> fetchMarkerImagesInBackground(List<String> urls) async {
    return await compute(_fetchImagesTask, urls);
  }

  /// Top-level function for [compute] to fetch images in parallel.
  static Future<Map<String, Uint8List?>> _fetchImagesTask(List<String> urls) async {
    final dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ));
    
    final Map<String, Uint8List?> results = {};
    
    // We can fetch up to 10 images at a time to avoid overwhelming the network
    const int batchSize = 10;
    for (int i = 0; i < urls.length; i += batchSize) {
      final int end = (i + batchSize < urls.length) ? i + batchSize : urls.length;
      final List<String> batch = urls.sublist(i, end);
      
      final List<Future<void>> futures = batch.map((url) async {
        if (url.isEmpty) return;
        try {
          final response = await dio.get<List<int>>(
            url,
            options: Options(responseType: ResponseType.bytes),
          );
          if (response.data != null) {
            results[url] = Uint8List.fromList(response.data!);
          }
        } catch (e) {
          debugPrint('Error fetching marker image from $url: $e');
          results[url] = null;
        }
      }).toList();
      
      await Future.wait(futures);
    }
    
    return results;
  }
}
