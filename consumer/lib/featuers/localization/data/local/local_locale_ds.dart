import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class LocalLocaleDataSource {
  final Directory dir;

  LocalLocaleDataSource(this.dir);

  File _file(Locale locale) =>
      File('${dir.path}/${locale.languageCode}.json');

  Future<Map<String, dynamic>?> read(Locale locale) async {

    final file = _file(locale);
    String? jsonString;
    if (await file.exists()){
      jsonString = await file.readAsString();
    }else{
      jsonString = await rootBundle
          .loadString('assets/translations/${locale.languageCode}.json');
    } // Added missing closing brace for the else block
    return await compute((String s) => jsonDecode(s) as Map<String, dynamic>?, jsonString!);
  }

  Future<void> save(Locale locale, Map<String, dynamic> data) async {
    final file = _file(locale);
    // Use compute() for encoding to keep UI thread free
    final jsonString = await compute((Map<String, dynamic> d) => jsonEncode(d), data);
    await file.writeAsString(jsonString);
  }
}
