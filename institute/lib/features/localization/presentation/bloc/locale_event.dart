part of 'locale_bloc.dart';

@immutable
sealed class LocaleEvent {}

class ChangeLocale extends LocaleEvent {
  final Locale locale;
  ChangeLocale(this.locale);
}

class SyncLocale extends LocaleEvent {
  final Locale locale;
  final bool isSilent;
  SyncLocale(this.locale, {this.isSilent = false});
}


