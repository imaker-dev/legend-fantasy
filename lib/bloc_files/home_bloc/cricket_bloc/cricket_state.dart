part of 'cricket_cubit.dart';

@immutable
sealed class CricketState {}

final class CricketInitial extends CricketState {}
final class CricketNoInternetConnection extends CricketState {}

final class CricketInitialApiCalling extends CricketState {}

final class CricketLoading extends CricketState {}

final class CricketGetUpcomingMatchSucess extends CricketState {
  final UpcomingMatchModel upcomingMatchModel;
  final UpcomingMatchModel featuredMatch;
  final JoinedMatchModel joinedMatchModel;
  CricketGetUpcomingMatchSucess(
      this.upcomingMatchModel, this.joinedMatchModel, this.featuredMatch);
}

final class CricketError extends CricketState {
  final String error;
  CricketError(this.error);
}

class NotificationLoaded extends CricketState {
  final dynamic data;
  NotificationLoaded(this.data);
}

class NotificationCatchError extends CricketState {
  final String message;
  NotificationCatchError(this.message);
}

final class BannerLoaded extends CricketState {
  final dynamic banner;
  BannerLoaded(this.banner);
}
