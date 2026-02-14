part of 'reward_cubit.dart';

@immutable
sealed class RewardState {}

final class RewardInitial extends RewardState {}

final class RewardApiCallingState extends RewardState {}

final class NoInternetConnection extends RewardState {}

final class RewardErrorState extends RewardState {
  final String error;
  RewardErrorState(this.error);
}

final class RewardSuccess extends RewardState {
  final dynamic rewardData;
  RewardSuccess(this.rewardData);
}
final class RewardLoadingState extends RewardState {}

