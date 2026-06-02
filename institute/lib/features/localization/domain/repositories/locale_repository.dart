import 'dart:ui';

abstract class LocaleRepository {
  Future<Map<String, dynamic>> load(Locale locale);
  Future<void> sync(Locale locale);
}
