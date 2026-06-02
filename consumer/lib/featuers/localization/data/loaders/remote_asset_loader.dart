import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';

import '../../domain/use_case/load_local_translations.dart';

class RemoteAssetLoader extends AssetLoader {
  final LoadLocalTranslations loadUseCase;

  RemoteAssetLoader(this.loadUseCase);

  @override
  Future<Map<String, dynamic>> load(
      String path, Locale locale) async {
    return await loadUseCase(locale);
  }
}
