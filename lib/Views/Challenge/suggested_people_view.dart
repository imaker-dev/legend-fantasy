import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/custom_challenge_suggest_people_card.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/challenge_suggest_user_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Challenge/challenge_request_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';
//ignore: must_be_immutable
class SuggestedPeopleView extends StatelessWidget {
  SuggestedPeopleView({super.key});

  final ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();
  ChallengeSuggestUserModel? challengeSuggestUserModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if (state is ChallengeApiCallingState) {
            context
                .read<ChallengeChatCubit>()
                .getChallengeSuggestUser(ChallengeJoinedUserModel());
          }
          if (state is ChallengeChatSucessState) {
            challengeSuggestUserModel = state.challengeSuggestUserModel;
          }
          if (state is ChallengeRequestSendSucess) {
            showTopSnackBar(context, state.data.message, sucessToast);
            pop(context);
            context.read<ChallengeChatCubit>().getChatList();
          }
          if (state is ChallengeChatErrorState) {
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if (state is ChallengeChatInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<ChallengeChatCubit>().callApi();
            }
            if (state is ChallengeChatSucessState) {
              challengeSuggestUserModel = state.challengeSuggestUserModel;
            }
            return Scaffold(
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(title: LocalizationService().getString('suggestedPeople', StringConstant.suggestedPeople))),
              body: Container(
                child: (state is ChallengeChatLoadingState)
                    ? CustomLoaderSkeleton(
                        widget: Container(
                          // padding: EdgeInsets.all(4),
                          height: 115,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border:
                                  Border.all(color: devinderColor, width: 1),
                              color: white.withOpacity(0.2)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: devinderColor),
                                  ),
                                  sbw(16),
                                  Expanded(
                                      child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 15,
                                        width: 60,
                                        decoration: BoxDecoration(
                                            color:
                                                devinderColor.withOpacity(0.5)),
                                      ),
                                      sb(5),
                                      Container(
                                        height: 15,
                                        width: deviceWidth(context) * 0.5,
                                        decoration: BoxDecoration(
                                            color:
                                                devinderColor.withOpacity(0.5)),
                                      ),
                                    ],
                                  ))
                                ],
                              ),
                              sb(10),
                              Card(
                                child: Container(
                                  width: deviceWidth(context),
                                  height: 22,
                                  decoration: const BoxDecoration(
                                    color: devinderColor,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        listLength: 10)
                    : SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                              challengeSuggestUserModel?.data?.length ?? 0,
                              (index) {
                            return CustomChallengeSuggestPeopleCard(
                                profileImageUrl: challengeSuggestUserModel
                                        ?.data?[index].profilePhoto ??
                                    ImagePathConstant.networkImage2,
                                skillScore: challengeSuggestUserModel
                                        ?.data?[index].skillScore ??
                                    '',
                                messageOnTap: () {
                                  sendMessage(
                                      context,
                                      challengeSuggestUserModel
                                              ?.data?[index].profilePhoto ??
                                          ImagePathConstant.networkImage2,
                                      challengeSuggestUserModel
                                              ?.data?[index].username ??
                                          '',
                                      challengeSuggestUserModel
                                              ?.data?[index].skillScore ??
                                          '--',
                                      challengeSuggestUserModel
                                              ?.data?[index].sId ??
                                          '');
                                },
                                onTap: () {
                                  callNextScreen(
                                      context, AppRoute.winnerProfile,
                                      argument: {
                                        'userId': challengeSuggestUserModel
                                            ?.data?[index].sId,
                                        'sportList': StringConstant.sportIds
                                      });
                                },
                                userName: challengeSuggestUserModel
                                        ?.data?[index].username ??
                                    '');
                          }),
                        ),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  sendMessage(BuildContext context, String profileImage, String userName,
      String skillScore, String oppositeUserId) {
    showModalBottomSheet(
        useSafeArea: true,
        constraints: const BoxConstraints(maxWidth: double.infinity),
        isScrollControlled: true,
        context: context,
        builder: (cContext) {
          return ChallengeRequestBottomSheet(
              profileImage: profileImage,
              userName: userName,
              skillScore: skillScore,
              sendTap: () {
                context
                    .read<ChallengeChatCubit>()
                    .sendChallengeRequest(oppositeUserId, 'send');
              },
              cancelTap: () {
                pop(context);
              });
        });
  }
}
