part of 'notification_cubit.dart';

@immutable
sealed class NotificationState {}

final class NotificationInitial extends NotificationState {}
class NotificationLoading extends NotificationState {}
class NotificationLoaded extends NotificationState {
  final dynamic data;
  NotificationLoaded(this.data);
}
class NotificationError extends NotificationState {
  final String message;
  NotificationError(this.message);
}
class NotificationCatchError extends NotificationState {
  final String message;
  NotificationCatchError(this.message);
}
class NotificationApi extends NotificationState {}
