import 'dart:ui';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../domain/use_case/sync_remote_translations.dart';

import 'package:shared_preferences/shared_preferences.dart';

part 'locale_event.dart';
part 'locale_state.dart';

class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  final SyncRemoteTranslations syncUseCase;
  final SharedPreferences prefs;
  static const String _localeKey = 'pl_locale';
  static const String _syncIdKey = 'pl_sync_id';
  
  // Cache the last sync results to prevent infinite loops on remount
  final Map<Locale, int> _lastSyncIds = {};
  final Map<Locale, DateTime> _lastSyncTimes = {};
  final Set<Locale> _activeSyncs = {};

  LocaleBloc(this.syncUseCase, this.prefs)
      : super(LocaleTranslationSyncSuccess(
          Locale(prefs.getString(_localeKey) ?? 'en'),
          syncId: prefs.getInt(_syncIdKey) ?? 0,
        )) {
    on<ChangeLocale>((e, emit) async {
      print("Locale change requested: ${e.locale.languageCode}");
      await _saveLocale(e.locale);
      
      // Do NOT change syncId for language changes. 
      // EasyLocalization handles language switching without needing a full tree remount.
      // We only change syncId in SyncLocale after downloading new files.
      emit(LocaleTranslationSyncSuccess(e.locale, syncId: _lastSyncIds[e.locale] ?? 0));
    });

    on<SyncLocale>((e, emit) async {
      await _saveLocale(e.locale);
      
      // Prevent multiple concurrent syncs for the same locale
      if (_activeSyncs.contains(e.locale)) {
        print("Sync already in progress for ${e.locale.languageCode}, ignoring redundant request.");
        return;
      }
      
      final now = DateTime.now();
      final lastSyncTime = _lastSyncTimes[e.locale];
      
      // Throttle: If we synced this locale less than 30 seconds ago, 
      // don't trigger a new sync and don't change the syncId.
      if (lastSyncTime != null && now.difference(lastSyncTime).inSeconds < 30) {
        print("Sync throttled for ${e.locale.languageCode}");
        emit(LocaleTranslationSyncSuccess(e.locale, syncId: _lastSyncIds[e.locale] ?? 0));
        return;
      }

      _activeSyncs.add(e.locale);
      
      if (!e.isSilent) {
        print("Starting visible locale sync for: ${e.locale.languageCode}");
        emit(LocaleTranslationSyncSuccess(e.locale, loading: true, syncId: _lastSyncIds[e.locale] ?? 0));
      } else {
        print("Starting silent locale sync for: ${e.locale.languageCode}");
      }
      
      try {
        await syncUseCase(e.locale);
        
        final newSyncId = DateTime.now().millisecondsSinceEpoch;
        _lastSyncIds[e.locale] = newSyncId;
        _lastSyncTimes[e.locale] = now;
        await prefs.setInt(_syncIdKey, newSyncId);
        
        print("Locale sync successful: ${e.locale.languageCode}, new syncId: $newSyncId");
        emit(LocaleTranslationSyncSuccess(e.locale, loading: false, syncId: newSyncId));
      } catch (error) {
        print("Locale sync failed: $error");
        emit(LocaleTranslationSyncSuccess(e.locale, loading: false, syncId: _lastSyncIds[e.locale] ?? 0));
      } finally {
        _activeSyncs.remove(e.locale);
      }
    });
  }

  Future<void> _saveLocale(Locale locale) async {
    await prefs.setString(_localeKey, locale.languageCode);
  }
}
