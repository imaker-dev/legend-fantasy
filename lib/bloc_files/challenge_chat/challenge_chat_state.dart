part of 'challenge_chat_cubit.dart';

@immutable
sealed class ChallengeChatState {}

final class ChallengeChatInitial extends ChallengeChatState {}
final class ChallengeChatLoadingState extends ChallengeChatState {}
final class ChallengeChatLoadMoreLoadingState extends ChallengeChatState {}

final class ChallengeApiCallingState extends ChallengeChatState {}

final class ChallengeChatSucessState extends ChallengeChatState {
 final ChallengeJoinedUserModel challengeJoinedUserModel;
 final ChallengeSuggestUserModel challengeSuggestUserModel;
  ChallengeChatSucessState(this.challengeJoinedUserModel,this.challengeSuggestUserModel);
}

final class ChallengeChatErrorState extends ChallengeChatState {
  final String error;
  ChallengeChatErrorState(this.error);
}
//ignore: must_be_immutable
final class ChallengeRequestSendSucess extends ChallengeChatState {
  var data;
  final String from;
  ChallengeRequestSendSucess(this.data, this.from);
}

final class ChallengeSelectGroupMember extends ChallengeChatState {
 final String selectMemberId;
 final UserData userData;
 ChallengeSelectGroupMember(this.selectMemberId, this.userData);
}

final class ChallengeSelectGroupImage extends ChallengeChatState{
  final String type;
  final File imageFile;
  ChallengeSelectGroupImage(this.type,this.imageFile);
}

final class ChallengeFilterContact extends ChallengeChatState{
  final ChallengeSuggestUserModel challengeSuggestUserModel;
  ChallengeFilterContact(this.challengeSuggestUserModel);
}

final class ChallengeChatAddMemberState extends ChallengeChatState{
  final ChallengeJoinedUserModel challengeJoinedUserModel;
  ChallengeChatAddMemberState(this.challengeJoinedUserModel);
}
//ignore: must_be_immutable
final class ChallengeJoinContestState extends ChallengeChatState{
 var data;
 ChallengeJoinContestState(this.data);
}


