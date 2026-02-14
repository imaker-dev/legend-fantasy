part of 'language_cubit.dart';

@immutable
sealed class LanguageState {}

class LanguageInitial extends LanguageState {}

class LanguageLoaded extends LanguageState {
  final String languageCode;
  LanguageLoaded(this.languageCode);
}

class LanguageBusy extends LanguageState {}
