import 'dart:convert';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/localization/data/model/Langauge_response.dart';

class RemoteLocaleDataSource {
  final Dio dio;

  RemoteLocaleDataSource(this.dio);

  Future<Map<String, dynamic>> fetch(Locale locale) async {
    // Step 1: Get metadata (file URL)
    final metaRes = await dio.get(EndPoints.langauge_translation,queryParameters:{"type":"traveller","code":"${locale.languageCode}"});

    final fileUrl = LangaugeResponse.fromJson(metaRes.data).data?.translation;


    if (fileUrl == null || fileUrl.isEmpty) {
      throw Exception('Translation file URL not found');
    }

    // Step 2: Download translation JSON from S3
    final fileRes = await dio.get(
      fileUrl,
      options: Options(
        responseType: ResponseType.plain,
      ),
    );
    
    // Use compute() for decoding to keep UI thread free
    final Map<String, dynamic> decoded = await compute((String s) => jsonDecode(s) as Map<String, dynamic>, fileRes.data as String);

    return decoded;
  }
}
