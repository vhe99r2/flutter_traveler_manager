import 'dart:convert';
import 'dart:io';
import 'dart:ui';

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
    }
    return json.decode(jsonString!);
  }

  Future<void> save(Locale locale, Map<String, dynamic> data) async {
    final file = _file(locale);
    await file.writeAsString(json.encode(data));
  }
}
