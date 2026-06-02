import 'dart:ui';

import '../repositories/locale_repository.dart';

class SyncRemoteTranslations {
  final LocaleRepository repository;

  SyncRemoteTranslations(this.repository);

  Future<void> call(Locale locale) {
    return repository.sync(locale);
  }
}
