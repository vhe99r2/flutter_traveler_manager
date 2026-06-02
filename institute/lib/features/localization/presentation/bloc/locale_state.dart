part of 'locale_bloc.dart';

@immutable
sealed class LocaleState {}

final class LocaleInitial extends LocaleState {}

class LocaleTranslationSyncSuccess extends LocaleState {
  final Locale locale;
  final bool loading;
  final int syncId;
  LocaleTranslationSyncSuccess(this.locale, {this.loading = false, this.syncId = 0});
}
