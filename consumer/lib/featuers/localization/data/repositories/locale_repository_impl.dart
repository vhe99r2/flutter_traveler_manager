import 'dart:ui';

import '../../domain/repositories/locale_repository.dart';
import '../local/local_locale_ds.dart';
import '../remote/remote_locale_ds.dart';

class LocaleRepositoryImpl implements LocaleRepository {
  final LocalLocaleDataSource local;
  final RemoteLocaleDataSource remote;

  LocaleRepositoryImpl(this.local, this.remote);

  @override
  Future<Map<String, dynamic>> load(Locale locale) async {
    final cached = await local.read(locale);
    if (cached != null) return cached;

    final remoteData = await remote.fetch(locale);
    await local.save(locale, remoteData);
    return remoteData;
  }

  @override
  Future<void> sync(Locale locale) async {
    final remoteData = await remote.fetch(locale);
    await local.save(locale, remoteData);
  }
}
