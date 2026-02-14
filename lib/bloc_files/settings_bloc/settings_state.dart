part of 'settings_cubit.dart';

@immutable
sealed class SettingsState {}

final class SettingsInitial extends SettingsState {}
final class SettingsLoaded extends SettingsState {
  final dynamic data;
  SettingsLoaded(this.data);
}
final class UserDataLoaded extends SettingsState {
  final dynamic data;
  UserDataLoaded(this.data);
}
final class SettingsLoading extends SettingsState {}
final class EnableNotification extends SettingsState {
  final bool onChange;
  final String type;
  EnableNotification(this.onChange,this.type);
}

final class SettingsError extends SettingsState {
   final String error;
      SettingsError(this.error);
}
