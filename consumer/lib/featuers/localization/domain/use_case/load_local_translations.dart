import 'dart:ui';

import '../repositories/locale_repository.dart';

class LoadLocalTranslations {
  final LocaleRepository repository;

  LoadLocalTranslations(this.repository);

  Future<Map<String, dynamic>> call(Locale locale) {
    return repository.load(locale);
  }
}
