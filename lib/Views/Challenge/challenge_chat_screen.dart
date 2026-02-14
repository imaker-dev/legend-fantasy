import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_challenge_contest_card.dart';
import 'package:fantasy_app/Custom/custom_join_contest_bottom_sheet.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Challenge/block_request_bottom_sheet.dart';
import 'package:fantasy_app/Views/Challenge/challenge_request_bottom_sheet.dart';
import 'package:fantasy_app/Views/Challenge/ignore_request_bottom.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';
import 'package:fantasy_app/main.dart';

class ChallengeChatScreen extends StatefulWidget {
  final ChallengeJoinedUser challengeJoinedUser;

  const ChallengeChatScreen({super.key, required this.challengeJoinedUser});

  @override
  State<ChallengeChatScreen> createState() => _ChallengeChatScreenState();
}

class _ChallengeChatScreenState extends State<ChallengeChatScreen> {
  final ScrollController _scrollController = ScrollController();
  ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();
  ChallengeJoinedUser? challengeJoinedUser;
  bool isOppositeWinner = false;
  bool isYouWinner = false;
  int page = 1;
  bool callApi = true;
  Map<String, dynamic> formData = {
    "pageSize": StringConstant.pageSize,
    "page": 1
  };
  @override
  void dispose() {
    //_scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if (state is ChallengeApiCallingState) {
            //call Chat History Api && ChatDetails socket
            if (page == 1) {
              context.read<ChallengeChatCubit>().userChatHistory(
                  widget.challengeJoinedUser.sId ?? '', formData);
            } else {
              Map<String, dynamic> formData = {
                "pageSize": StringConstant.pageSize,
                "page": page
              };
              context.read<ChallengeChatCubit>().getMoreUserChatHistory(
                  widget.challengeJoinedUser.sId ?? '', formData);
            }
          }
          if (state is ChallengeChatErrorState) {
            //show error message
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is ChallengeRequestSendSucess) {
            //show toast if ignore,exit from the chat,send,block & unBlock user,mute Notification,Group Request accept api sucess message
            showTopSnackBar(context, state.data.message, sucessToast);
            if (state.from == 'ignore' || state.from == 'exit') {
              pop(context);
            } else if (state.from == 'send') {
              pop(context);
              context.read<ChallengeChatCubit>().callApi();
            } else if (state.from == 'block' ||
                state.from == 'unblock' ||
                state.from == 'mute' ||
                state.from == 'gAccept' /*||state.from=='sAccept'*/) {
              context.read<ChallengeChatCubit>().callApi();
            }
          }
          if (state is ChallengeChatSucessState) {
            //get chat History data
            if (page == 1) {
              challengeJoinedUser = ChallengeJoinedUser();
              challengeJoinedUser = state.challengeJoinedUserModel.data?.first;
              if ((challengeJoinedUser?.unreadCount ?? 0) > 0) {
                context.read<ChallengeChatCubit>().readChatMessages(
                    challengeJoinedUser?.sId ?? '',
                    'readMessage',
                    challengeJoinedUser?.unreadCount ?? 0);
              }
            } else {
              if (state.challengeJoinedUserModel.data?.first.chatArray
                      ?.isNotEmpty ??
                  false) {
                challengeJoinedUser?.chatArray?.insertAll(0,
                    state.challengeJoinedUserModel.data?.first.chatArray ?? []);
                callApi = true;
              }
            }

            int currentWin = challengeJoinedUser?.currentWinCount ?? 0;
            int oppositeWin = challengeJoinedUser?.oppositeWinCount ?? 0;
            if (currentWin > oppositeWin) {
              isYouWinner = true;
            } else if (oppositeWin > currentWin) {
              isOppositeWinner = true;
            } else {
              isOppositeWinner = false;
              isYouWinner = false;
            }
            if (challengeJoinedUser?.groupMembers?.isNotEmpty ?? false) {
              bool isInGroup = challengeJoinedUser?.groupMembers
                      ?.any((member) => member.userId == userId) ??
                  false;
              if (!isInGroup) {
                showTopSnackBar(
                    context, 'You are remove from the group', warnToast);
                pop(context);
              }
            } else if ((challengeJoinedUser?.groupMembers?.isEmpty ?? false) &&
                (challengeJoinedUser?.oppositeUserId?.isEmpty ?? false)) {
              pop(context);
            }
            _scrollController.addListener(() {
              if (_scrollController.position.pixels ==
                  _scrollController.position.maxScrollExtent) {
                if (callApi) {
                  callApi = false;
                  page++;
                  context.read<ChallengeChatCubit>().callApi();
                }
              }
            });
          }
          if (state is ChallengeJoinContestState) {
            //join challenge contest
            showTopSnackBar(context, state.data.message, sucessToast);
            pop(context);
            context.read<ChallengeChatCubit>().callApi();
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if (state is ChallengeChatInitial) {
              //emit api calling state
              context.read<ChallengeChatCubit>().callApi();
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: AppBar(
                backgroundColor: black,
                systemOverlayStyle: SystemUiOverlayStyle.light,
                title: InkWell(
                  onTap: () {
                    //If{chat is direct chat then navigate to opposite user profile}else{navigate to group details screen}
                    if (challengeJoinedUser?.groupMembers?.isEmpty ?? false) {
                      callNextScreen(context, AppRoute.winnerProfile,
                          argument: {
                            'userId': challengeJoinedUser?.oppositeUserId ?? '',
                            'sportList': StringConstant.sportIds
                          });
                    } else {
                      callNextScreenThen(
                          context, AppRoute.challengeChatGroupDetails, (then) {
                        context.read<ChallengeChatCubit>().callApi();
                      }, argument: {
                        'challengeJoinedUser': widget.challengeJoinedUser
                      });
                    }
                  },
                  overlayColor: WidgetStateColor.transparent,
                  child: Row(
                    children: [
                      Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: white, width: 1)),
                        child: ClipOval(
                            child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          imageUrl: challengeJoinedUser
                                      ?.groupMembers?.isEmpty ??
                                  false
                              ? challengeJoinedUser?.oppositeUserProfilePhoto ??
                                  ImagePathConstant.networkImage2
                              : challengeJoinedUser?.groupImage ??
                                  ImagePathConstant.networkImage2,
                          placeholder: (context, url) =>
                              Image.network(ImagePathConstant.networkImage2),
                          errorWidget: (context, url, err) =>
                              Image.network(ImagePathConstant.networkImage2),
                        )),
                      ),
                      sbw(10),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            challengeJoinedUser?.groupMembers?.isEmpty ?? false
                                ? challengeJoinedUser?.oppositeUserName
                                        .toString()
                                        .toUpperCase() ??
                                    ''
                                : challengeJoinedUser?.groupTitle
                                        .toString()
                                        .toUpperCase() ??
                                    '',
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextThemeFile.white12w600Poppins(context),
                          ),
                          (state is ChallengeChatLoadingState)
                              ? Container()
                              : (challengeJoinedUser?.groupMembers?.isEmpty ??
                                      false)
                                  ? Text(
                                      '${LocalizationService().getString('skillScore', StringConstant.skillScore)}: ${challengeJoinedUser?.oppositeSkillScore ?? ''}',
                                      style: TextThemeFile.white10MediumPoppins(
                                          context),
                                    )
                                  : Text(
                                      '${challengeJoinedUser?.groupMembers?.length} ${LocalizationService().getString('participant', StringConstant.participant)}',
                                      style: TextThemeFile.white10MediumPoppins(
                                          context),
                                    )
                        ],
                      )
                    ],
                  ),
                ),
                leading: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: GestureDetector(
                    onTap: () {
                      pop(context);
                    },
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: transparent /*white.withOpacity(.25)*/,
                      child: SvgPicture.asset(
                        ImagePathConstant.backArrow,
                        colorFilter:
                            const ColorFilter.mode(white, BlendMode.srcIn),
                        height: 28,
                        width: 28,
                      ),
                    ),
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                          constraints:
                              const BoxConstraints(maxWidth: double.infinity),
                          context: context,
                          builder: (builder) {
                            return Container(
                                decoration: const BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(1.0),
                                        topRight: Radius.circular(1.0))),
                                child: (challengeJoinedUser
                                            ?.groupMembers?.isEmpty ??
                                        false)
                                    ? Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (challengeJoinedUser?.isAccepted ??
                                              false) ...[
                                            InkWell(
                                              onTap: () {
                                                pop(context);
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .muteChallengeChat(
                                                        challengeJoinedUser
                                                                ?.sId ??
                                                            '',
                                                        'mute');
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 16,
                                                    right: 16,
                                                    bottom: 12,
                                                    top: 12),
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        bottom: BorderSide(
                                                            color:
                                                                arrowBackground,
                                                            width: 1))),
                                                child: Row(
                                                  children: [
                                                    challengeJoinedUser?.muteFor
                                                                ?.contains(
                                                                    userId) ??
                                                            false
                                                        ? SvgPicture.asset(
                                                            ImagePathConstant
                                                                .unMuteIcon)
                                                        : SvgPicture.asset(
                                                            ImagePathConstant
                                                                .muteIcon),
                                                    sbw(16),
                                                    Text(
                                                      challengeJoinedUser
                                                                  ?.muteFor
                                                                  ?.contains(
                                                                      userId) ??
                                                              false
                                                          ? LocalizationService()
                                                              .getString(
                                                                  'unMuteNotification',
                                                                  StringConstant
                                                                      .unMuteNotification)
                                                          : LocalizationService()
                                                              .getString(
                                                                  'muteNotification',
                                                                  StringConstant
                                                                      .muteNotification),
                                                      style: TextThemeFile
                                                          .black14SemiBoldPoppins(
                                                              context),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                          InkWell(
                                            onTap: () {
                                              pop(context);
                                              context
                                                  .read<ChallengeChatCubit>()
                                                  .exitChallengeChat(
                                                      challengeJoinedUser
                                                              ?.sId ??
                                                          '',
                                                      'exit');
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 16,
                                                  right: 16,
                                                  bottom: 12,
                                                  top: 12),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              arrowBackground,
                                                          width: 1))),
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    ImagePathConstant.logout,
                                                    height: 20,
                                                    width: 20,
                                                  ),
                                                  sbw(16),
                                                  Text(
                                                    LocalizationService()
                                                        .getString(
                                                            'exitChat',
                                                            StringConstant
                                                                .exitChat),
                                                    style: TextThemeFile
                                                        .black14SemiBoldPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          if (!(challengeJoinedUser?.blocked ??
                                              false)) ...[
                                            InkWell(
                                              onTap: () {
                                                pop(context);
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .blockChallengeChatUser(
                                                        challengeJoinedUser
                                                                ?.sId ??
                                                            '',
                                                        'block');
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 16,
                                                    right: 16,
                                                    bottom: 12,
                                                    top: 12),
                                                decoration: BoxDecoration(
                                                    border: Border(
                                                        bottom: BorderSide(
                                                            color:
                                                                arrowBackground,
                                                            width: 1))),
                                                child: Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      ImagePathConstant
                                                          .blockUserImage,
                                                      height: 20,
                                                      width: 20,
                                                    ),
                                                    sbw(16),
                                                    Text(
                                                      LocalizationService()
                                                          .getString(
                                                              'block',
                                                              StringConstant
                                                                  .block),
                                                      style: TextThemeFile
                                                          .black14SemiBoldPoppins(
                                                              context),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ]
                                        ],
                                      )
                                    : Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              pop(context);
                                              callNextScreenThen(context,
                                                  AppRoute.challengeCreateChat,
                                                  (then) {
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .callApi();
                                              }, argument: {
                                                "from": '2',
                                                "chatId":
                                                    challengeJoinedUser?.sId ??
                                                        ''
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 16,
                                                  right: 16,
                                                  bottom: 12,
                                                  top: 12),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              arrowBackground,
                                                          width: 1))),
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.add_circle_outline,
                                                    color: black,
                                                  ),
                                                  sbw(16),
                                                  Text(
                                                    LocalizationService()
                                                        .getString(
                                                            'addParticipants',
                                                            StringConstant
                                                                .addParticipants),
                                                    style: TextThemeFile
                                                        .black14SemiBoldPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {},
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 16,
                                                  right: 16,
                                                  bottom: 12,
                                                  top: 12),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              arrowBackground,
                                                          width: 1))),
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    ImagePathConstant
                                                        .linkClipIcon,
                                                    height: 20,
                                                    width: 20,
                                                  ),
                                                  sbw(16),
                                                  Text(
                                                    LocalizationService().getString(
                                                        'shareLinkToFriend',
                                                        StringConstant
                                                            .shareLinkToFriend),
                                                    style: TextThemeFile
                                                        .black14SemiBoldPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              pop(context);
                                              context
                                                  .read<ChallengeChatCubit>()
                                                  .muteChallengeChat(
                                                      challengeJoinedUser
                                                              ?.sId ??
                                                          '',
                                                      'mute');
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 16,
                                                  right: 16,
                                                  bottom: 12,
                                                  top: 12),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              arrowBackground,
                                                          width: 1))),
                                              child: Row(
                                                children: [
                                                  challengeJoinedUser?.muteFor
                                                              ?.contains(
                                                                  userId) ??
                                                          false
                                                      ? SvgPicture.asset(
                                                          ImagePathConstant
                                                              .unMuteIcon)
                                                      : SvgPicture.asset(
                                                          ImagePathConstant
                                                              .muteIcon),
                                                  sbw(16),
                                                  Text(
                                                    challengeJoinedUser?.muteFor
                                                                ?.contains(
                                                                    userId) ??
                                                            false
                                                        ? LocalizationService()
                                                            .getString(
                                                                'unMuteNotification',
                                                                StringConstant
                                                                    .unMuteNotification)
                                                        : LocalizationService()
                                                            .getString(
                                                                'muteNotification',
                                                                StringConstant
                                                                    .muteNotification),
                                                    style: TextThemeFile
                                                        .black14SemiBoldPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              pop(context);
                                              callNextScreenThen(
                                                  context,
                                                  AppRoute
                                                      .challengeChatGroupDetails,
                                                  (then) {
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .callApi();
                                              }, argument: {
                                                'challengeJoinedUser':
                                                    widget.challengeJoinedUser
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 16,
                                                  right: 16,
                                                  bottom: 12,
                                                  top: 12),
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              arrowBackground,
                                                          width: 1))),
                                              child: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    ImagePathConstant.groupChat,
                                                    height: 20,
                                                    width: 20,
                                                  ),
                                                  sbw(16),
                                                  Text(
                                                    LocalizationService()
                                                        .getString(
                                                            'viewGroupInfo',
                                                            StringConstant
                                                                .viewGroupInfo),
                                                    style: TextThemeFile
                                                        .black14SemiBoldPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ));
                          });
                    },
                    child: const Icon(
                      Icons.more_vert,
                      color: white,
                    ),
                  ),
                  sbw(16)
                ],
              ),
              body: Container(
                child: (state is ChallengeChatLoadingState)
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [showProgressBar()],
                      )
                    : (state is! ChallengeChatLoadingState) ||
                            (state is! ChallengeChatInitial)
                        ? Column(
                            children: [
                              //Direct chat both user winner count view
                              if (challengeJoinedUser?.groupMembers?.isEmpty ??
                                  false)
                                Container(
                                  margin: const EdgeInsets.only(
                                    left: 16,
                                    right: 16,
                                  ),
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        challengeChatGradient1,
                                        liveScoreCard
                                      ]),
                                      borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(10),
                                          bottomLeft: Radius.circular(10))),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.only(
                                              left: 6,
                                              right: 6,
                                              top: 8,
                                              bottom: 8),
                                          decoration: BoxDecoration(
                                              color: white.withOpacity(0.11),
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              if (isOppositeWinner) ...[
                                                SvgPicture.asset(
                                                    ImagePathConstant
                                                        .challengeWinnerKing),
                                                sbw(5),
                                              ],
                                              Text(
                                                challengeJoinedUser
                                                        ?.oppositeUserName
                                                        .toString() ??
                                                    '',
                                                softWrap: true,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextThemeFile
                                                    .white12MediumPoppins(
                                                        context),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        constraints:
                                            const BoxConstraints(minWidth: 80),
                                        child: Text(
                                          '${challengeJoinedUser?.oppositeWinCount ?? '0'} VS ${challengeJoinedUser?.currentWinCount ?? '0'}',
                                          style:
                                              TextThemeFile.white12w600Poppins(
                                                  context),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.only(
                                              left: 6,
                                              right: 6,
                                              top: 8,
                                              bottom: 8),
                                          decoration: BoxDecoration(
                                              color: white.withOpacity(0.11),
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              if (isYouWinner) ...[
                                                SvgPicture.asset(
                                                    ImagePathConstant
                                                        .challengeWinnerKing),
                                                sbw(5),
                                              ],
                                              Text(
                                                StringConstant.you,
                                                softWrap: true,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextThemeFile
                                                    .white12MediumPoppins(
                                                        context),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              Expanded(
                                  child: Container(
                                margin: const EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                ),
                                child: SingleChildScrollView(
                                  reverse: true,
                                  padding: EdgeInsets.only(
                                      bottom: ((challengeJoinedUser?.groupMembers?.isEmpty ?? false) &&
                                                  (challengeJoinedUser?.isAccepted ??
                                                      false)) ||
                                              ((challengeJoinedUser?.groupMembers
                                                              ?.isNotEmpty ??
                                                          false) &&
                                                      (!(challengeJoinedUser?.onlyAdmin ?? false) &&
                                                          isUserAccepted(
                                                              challengeJoinedUser?.groupMembers ??
                                                                  [],
                                                              userId ?? '')) ||
                                                  ((challengeJoinedUser?.onlyAdmin ?? false) &&
                                                      (challengeJoinedUser?.groupMembers
                                                              ?.any((member) => member.userId == userId && (member.isAdmin ?? false)) ??
                                                          false)))
                                          ? 70
                                          : 80),
                                  controller: _scrollController,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      if (state
                                          is ChallengeChatLoadMoreLoadingState)
                                        Container(
                                          margin:
                                              const EdgeInsets.only(top: 16),
                                          height: 25,
                                          width: 25,
                                          child: showProgressBar(),
                                        ),
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: challengeJoinedUser
                                                ?.chatArray?.length ??
                                            0,
                                        itemBuilder: (context, index) {
                                          String fDate = formatDateInDDMMYYY(
                                              challengeJoinedUser
                                                      ?.chatArray?[index]
                                                      .createdAt
                                                      .toString() ??
                                                  '');
                                          bool isDifferentDate = index == 0 ||
                                              formattedDate(challengeJoinedUser
                                                          ?.chatArray?[
                                                              index - 1]
                                                          .createdAt ??
                                                      "") !=
                                                  fDate;
                                          //if in chat contest so contest join btn is enable or not
                                          bool isJoinBtnEnable = false;
                                          if (checkJoinVisible(
                                                  challengeJoinedUser
                                                          ?.chatArray?[index]
                                                          .contest
                                                          ?.sId ??
                                                      '',
                                                  challengeJoinedUser
                                                          ?.chatArray?[index]
                                                          .contest
                                                          ?.perUserTeams ??
                                                      0,
                                                  challengeJoinedUser
                                                          ?.chatArray?[index]
                                                          .userTeam ??
                                                      []) &&
                                              challengeJoinedUser
                                                      ?.chatArray?[index]
                                                      .contest
                                                      ?.currentParticipants !=
                                                  challengeJoinedUser
                                                      ?.chatArray?[index]
                                                      .contest
                                                      ?.maxParticipants &&
                                              calculateTimeUntilMatchStart(
                                                      int.parse(
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .match
                                                                  ?.startDate ??
                                                              '0')) !=
                                                  'Complete') {
                                            isJoinBtnEnable = true;
                                          }
                                          return (challengeJoinedUser
                                                      ?.chatArray?[index]
                                                      .notification ==
                                                  '') //if{notification message == '' so chat is text or contest} else {someone join the group}
                                              ? Column(children: [
                                                  if (isDifferentDate) ...[
                                                    //show the time difference tag
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 5,
                                                                  top: 10),
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 8,
                                                                  right: 8,
                                                                  top: 4,
                                                                  bottom: 4),
                                                          decoration: BoxDecoration(
                                                              color: withdrawDetailsGradient2
                                                                  .withOpacity(
                                                                      0.12),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20)),
                                                          child: Text(
                                                            formatDate(challengeJoinedUser
                                                                    ?.chatArray?[
                                                                        index]
                                                                    .createdAt ??
                                                                ''),
                                                            style: TextThemeFile
                                                                .black10MediumPoppins(
                                                                    context),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                  if (challengeJoinedUser?.chatArray?[index].message == "" &&
                                                      challengeJoinedUser
                                                              ?.chatArray?[
                                                                  index]
                                                              .heading ==
                                                          "" &&
                                                      challengeJoinedUser
                                                              ?.chatArray?[
                                                                  index]
                                                              .text ==
                                                          "") ...[
                                                    //chat array message == '' so chat is Contest other wise text
                                                    CustomChallengeContestCard(
                                                      onTap: () {
                                                        initialTab = (challengeJoinedUser
                                                                    ?.chatArray?[
                                                                        index]
                                                                    .match
                                                                    ?.sportId ??
                                                                0) -
                                                            1;
                                                        //if{match time is left then navigate to MyMatchDetailsView 2}else{navigate to contest details Screen}
                                                        if ((calculateTimeUntilMatchStart(int.parse(
                                                                challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .match
                                                                        ?.startDate ??
                                                                    '0')) ==
                                                            'Complete')) {
                                                          callNextScreenThen(
                                                              context,
                                                              AppRoute
                                                                  .myMatchDetailsView2Page,
                                                              (then) {},
                                                              argument: {
                                                                'matchStatus':
                                                                    StringConstant
                                                                        .completed,
                                                                'matchData': MatchData(
                                                                    matchDetails: challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .match),
                                                                'contestData':
                                                                    challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .contest
                                                              });
                                                        } else {
                                                          callNextScreenThen(
                                                              context,
                                                              AppRoute
                                                                  .contestDetailPage,
                                                              (then) {
                                                            context
                                                                .read<
                                                                    ChallengeChatCubit>()
                                                                .callApi();
                                                          }, argument: {
                                                            'contestModel':
                                                                challengeJoinedUser
                                                                    ?.chatArray?[
                                                                        index]
                                                                    .contest,
                                                            'upcomingMatchModel':
                                                                challengeJoinedUser
                                                                    ?.chatArray?[
                                                                        index]
                                                                    .match,
                                                            'fromIndex': 0,
                                                            'chatId':
                                                                challengeJoinedUser
                                                                        ?.sId ??
                                                                    ''
                                                          });
                                                        }
                                                      },
                                                      oppositeUserName:
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .fromUserName ??
                                                              '',
                                                      oppositeUserProfile:
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .fromUserImage ??
                                                              ImagePathConstant
                                                                  .networkImage2,
                                                      isOppositeMessage:
                                                          (challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .fromUserId !=
                                                              userId),
                                                      contestData:
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .contest ??
                                                              ContestData(
                                                                  perUserTeams:
                                                                      0),
                                                      upcomingMatchData:
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .match ??
                                                              UpcomingMatchData(),
                                                      createdDate:
                                                          challengeJoinedUser
                                                                  ?.chatArray?[
                                                                      index]
                                                                  .createdAt ??
                                                              '',
                                                      joinBtn: InkWell(
                                                        onTap: () async {
                                                          if (isJoinBtnEnable) {
                                                            //String? balance = await AppPreference.getString(StringConstant.balance);
                                                            int userCreatedTeamCount =
                                                                challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .userTeam
                                                                        ?.length ??
                                                                    0;
                                                            if (/*double.parse(balance ?? '0') >= double.parse(challengeJoinedUser?.chatArray?[index].contest?.entryFee ?? '0')*/ true) {
                                                              if (userCreatedTeamCount >
                                                                  0) {
                                                                if (userCreatedTeamCount ==
                                                                    1) {
                                                                  if (challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .userTeam
                                                                          ?.first
                                                                          .contestId
                                                                          ?.contains(challengeJoinedUser
                                                                              ?.chatArray?[index]
                                                                              .contest
                                                                              ?.sId) ??
                                                                      false) {
                                                                    initialTab =
                                                                        (challengeJoinedUser?.chatArray?[index].match?.sportId ??
                                                                                0) -
                                                                            1;
                                                                    callNextScreenThen(
                                                                        context,
                                                                        AppRoute
                                                                            .createTeamTabPage,
                                                                        (onValue) {
                                                                      if (onValue !=
                                                                              null &&
                                                                          onValue['teamIds'] !=
                                                                              null) {
                                                                        joinContestBottomSheet(
                                                                            context,
                                                                            state,
                                                                            challengeJoinedUser?.chatArray?[index].contest?.entryFee ??
                                                                                '0',
                                                                            challengeJoinedUser?.chatArray?[index].contest?.sId ??
                                                                                '',
                                                                            onValue[
                                                                                'teamIds'],
                                                                            challengeJoinedUser?.chatArray?[index].match?.matchId ??
                                                                                '');
                                                                      } else {
                                                                        //print(onValue);
                                                                      }
                                                                    }, argument: {
                                                                      'contestId': challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .contest
                                                                          ?.sId,
                                                                      'teamId':
                                                                          '',
                                                                      'amount': int.parse(challengeJoinedUser
                                                                              ?.chatArray?[index]
                                                                              .contest
                                                                              ?.entryFee ??
                                                                          "0"),
                                                                      'upcomingmatchModel': challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .match,
                                                                      'mode':
                                                                          'add',
                                                                      'isFromPrivateContest':
                                                                          true
                                                                    });
                                                                  } else {
                                                                    joinContestBottomSheet(
                                                                        context,
                                                                        state,
                                                                        challengeJoinedUser?.chatArray?[index].contest?.entryFee ??
                                                                            '0',
                                                                        challengeJoinedUser?.chatArray?[index].contest?.sId ??
                                                                            '',
                                                                        [
                                                                          challengeJoinedUser?.chatArray?[index].userTeam?.first.sId ??
                                                                              ''
                                                                        ],
                                                                        challengeJoinedUser?.chatArray?[index].match?.matchId ??
                                                                            '');
                                                                  }
                                                                } else {
                                                                  callNextScreenThen(
                                                                      context,
                                                                      AppRoute
                                                                          .selectTeam,
                                                                      (onValue) {
                                                                    if (onValue[
                                                                            'teamIds'] !=
                                                                        null) {
                                                                      joinContestBottomSheet(
                                                                          context,
                                                                          state,
                                                                          challengeJoinedUser?.chatArray?[index].contest?.entryFee ??
                                                                              '0',
                                                                          challengeJoinedUser?.chatArray?[index].contest?.sId ??
                                                                              '0',
                                                                          onValue[
                                                                              'teamIds'],
                                                                          challengeJoinedUser?.chatArray?[index].match?.matchId ??
                                                                              '');
                                                                    }
                                                                  }, argument: {
                                                                    'upcomingMatchData': challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .match,
                                                                    'contestData': challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .contest,
                                                                    'isMultipleTeam':
                                                                        (challengeJoinedUser?.chatArray?[index].contest?.perUserTeams ?? 0) >
                                                                                1
                                                                            ? true
                                                                            : false,
                                                                    'isFromPrivate':
                                                                        true
                                                                  });
                                                                }
                                                              } else {
                                                                initialTab = (challengeJoinedUser
                                                                            ?.chatArray?[index]
                                                                            .match
                                                                            ?.sportId ??
                                                                        0) -
                                                                    1;
                                                                callNextScreenThen(
                                                                    context,
                                                                    AppRoute
                                                                        .createTeamTabPage,
                                                                    (onValue) {
                                                                  if (onValue !=
                                                                          null &&
                                                                      onValue['teamIds'] !=
                                                                          null) {
                                                                    joinContestBottomSheet(
                                                                        context,
                                                                        state,
                                                                        challengeJoinedUser?.chatArray?[index].contest?.entryFee ??
                                                                            '0',
                                                                        challengeJoinedUser?.chatArray?[index].contest?.sId ??
                                                                            '',
                                                                        onValue[
                                                                            'teamIds'],
                                                                        challengeJoinedUser?.chatArray?[index].match?.matchId ??
                                                                            '');
                                                                  } else {
                                                                    //print(onValue);
                                                                  }
                                                                }, argument: {
                                                                  'contestId': challengeJoinedUser
                                                                      ?.chatArray?[
                                                                          index]
                                                                      .contest
                                                                      ?.sId,
                                                                  'teamId': '',
                                                                  'amount': int.parse(challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .contest
                                                                          ?.entryFee ??
                                                                      "0"),
                                                                  'upcomingmatchModel':
                                                                      challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .match,
                                                                  'mode': 'add',
                                                                  'isFromPrivateContest':
                                                                      true
                                                                });
                                                              }
                                                            }
                                                          }
                                                        },
                                                        child: Container(
                                                          alignment:
                                                              Alignment.center,
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 5,
                                                                  bottom: 5),
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                                  bottom: 8),
                                                          decoration: BoxDecoration(
                                                              color: isJoinBtnEnable
                                                                  ? skillScoreMainGradient3
                                                                  : transparent
                                                                      .withOpacity(
                                                                          0.1),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          4)),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Text(
                                                                StringConstant
                                                                    .rupeesTitle,
                                                                style: isJoinBtnEnable
                                                                    ? TextThemeFile
                                                                        .white14SemiBold(
                                                                            context)
                                                                    : TextThemeFile
                                                                        .activeText14SemiBold(
                                                                            context),
                                                              ),
                                                              Text(
                                                                challengeJoinedUser
                                                                        ?.chatArray?[
                                                                            index]
                                                                        .contest
                                                                        ?.entryFee ??
                                                                    '0',
                                                                style: isJoinBtnEnable
                                                                    ? TextThemeFile
                                                                        .white14SemiBoldPoppins(
                                                                            context)
                                                                    : TextThemeFile
                                                                        .activeText14BoldPoppins(
                                                                            context),
                                                              ),
                                                              if (!isJoinBtnEnable) ...[
                                                                sbw(5),
                                                                Text(
                                                                  LocalizationService().getString(
                                                                      'joined',
                                                                      StringConstant
                                                                          .joined),
                                                                  style: TextThemeFile
                                                                      .activeText14BoldPoppins(
                                                                          context),
                                                                )
                                                              ]
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ] else if (challengeJoinedUser
                                                          ?.chatArray?[index]
                                                          .message !=
                                                      "") ...[
                                                    Row(
                                                      mainAxisAlignment:
                                                          (challengeJoinedUser
                                                                      ?.chatArray?[
                                                                          index]
                                                                      .fromUserId !=
                                                                  userId)
                                                              ? MainAxisAlignment
                                                                  .start
                                                              : MainAxisAlignment
                                                                  .end,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        if (challengeJoinedUser
                                                                ?.chatArray?[
                                                                    index]
                                                                .fromUserId !=
                                                            userId) ...[
                                                          //if is message is other user so show left side
                                                          Container(
                                                            height: 40,
                                                            width: 40,
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    color:
                                                                        arrowBackground,
                                                                    width: 1)),
                                                            child: ClipOval(
                                                                child:
                                                                    CachedNetworkImage(
                                                              fit: BoxFit.cover,
                                                              imageUrl: challengeJoinedUser
                                                                      ?.chatArray?[
                                                                          index]
                                                                      .fromUserImage ??
                                                                  ImagePathConstant
                                                                      .networkImage2,
                                                              errorWidget: (context,
                                                                      url,
                                                                      err) =>
                                                                  Image.network(
                                                                      ImagePathConstant
                                                                          .networkImage2),
                                                            )),
                                                          ),
                                                          sbw(5),
                                                        ],
                                                        IntrinsicWidth(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              //if message from other member so show his username
                                                              if (challengeJoinedUser
                                                                      ?.chatArray?[
                                                                          index]
                                                                      .fromUserId !=
                                                                  userId)
                                                                Text(
                                                                  challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .fromUserName
                                                                          ?.toUpperCase() ??
                                                                      '',
                                                                  style: TextThemeFile
                                                                      .black12SemiBoldPoppins(
                                                                          context),
                                                                ),
                                                              Container(
                                                                constraints: BoxConstraints(
                                                                    maxWidth:
                                                                        deviceWidth(context) *
                                                                            0.6),
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            10,
                                                                        right:
                                                                            10,
                                                                        top: 4,
                                                                        bottom:
                                                                            4),
                                                                decoration: BoxDecoration(
                                                                    color:
                                                                        white,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8)),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      challengeJoinedUser
                                                                              ?.chatArray?[index]
                                                                              .message ??
                                                                          '',
                                                                      style: TextThemeFile
                                                                          .black12NormalPoppins(
                                                                              context),
                                                                    ),
                                                                    sb(3),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .end,
                                                                      children: [
                                                                        Text(
                                                                          formatTimeInAMPM(challengeJoinedUser?.chatArray?[index].createdAt ??
                                                                              ''),
                                                                          style:
                                                                              TextThemeFile.black12NormalPoppins(context),
                                                                        ),
                                                                      ],
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                    sb(8),
                                                  ] else if (challengeJoinedUser
                                                              ?.chatArray?[
                                                                  index]
                                                              .message ==
                                                          "" &&
                                                      challengeJoinedUser
                                                              ?.chatArray?[
                                                                  index]
                                                              .heading !=
                                                          "" &&
                                                      challengeJoinedUser
                                                              ?.chatArray?[
                                                                  index]
                                                              .text !=
                                                          "") ...[
                                                    Container(
                                                      alignment:
                                                          Alignment.center,
                                                      //color: Colors.green,
                                                      margin:
                                                          const EdgeInsets.only(
                                                              left: 43,
                                                              right: 43,
                                                              top: 17,
                                                              bottom: 10),
                                                      child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          Container(
                                                            width: deviceWidth(
                                                                context),
                                                            margin:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 17),
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 8,
                                                                    right: 8,
                                                                    top: 26,
                                                                    bottom: 8),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                        10),
                                                                color: splashBgColor
                                                                    .withOpacity(
                                                                        0.05),
                                                                border: Border.all(
                                                                    color:
                                                                        splashBgColor,
                                                                    width:
                                                                        0.5)),
                                                            child: Column(
                                                              children: [
                                                                Text(
                                                                  challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .heading ??
                                                                      '',
                                                                  style: TextThemeFile
                                                                      .splashBgColor11SemiBoldPoppins(
                                                                          context),
                                                                ),
                                                                sb(3),
                                                                Text(
                                                                  challengeJoinedUser
                                                                          ?.chatArray?[
                                                                              index]
                                                                          .text ??
                                                                      '',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextThemeFile
                                                                      .black11PoppinsRegular(
                                                                          context),
                                                                ),
                                                                InkWell(
                                                                  onTap: () {
                                                                    if (challengeJoinedUser
                                                                            ?.groupMembers
                                                                            ?.isNotEmpty ??
                                                                        false) {
                                                                      callNextScreenThen(
                                                                          context,
                                                                          AppRoute
                                                                              .challengeCreateChat,
                                                                          (then) {
                                                                        context
                                                                            .read<ChallengeChatCubit>()
                                                                            .callApi();
                                                                      }, argument: {
                                                                        "from":
                                                                            '2',
                                                                        "chatId":
                                                                            challengeJoinedUser?.sId ??
                                                                                ''
                                                                      });
                                                                    } else {
                                                                      if (webViewData[
                                                                              'knowMoreChallengeChat'] !=
                                                                          '') {
                                                                        callNextScreen(
                                                                            context,
                                                                            AppRoute.webView,
                                                                            argument: {
                                                                              'screenName': '22'
                                                                            });
                                                                      }
                                                                    }
                                                                  },
                                                                  child: Container(
                                                                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: blackBg, width: 0.5))),
                                                                      child: Text(
                                                                        challengeJoinedUser?.groupMembers?.isNotEmpty ??
                                                                                false
                                                                            ? StringConstant.addYouContact
                                                                            : StringConstant.knowMore,
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: TextThemeFile.black11MediumPoppins(
                                                                            context),
                                                                      )),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Positioned(
                                                            top: 0,
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(5),
                                                              decoration: const BoxDecoration(
                                                                  color:
                                                                      splashBgColor,
                                                                  shape: BoxShape
                                                                      .circle),
                                                              child: SvgPicture
                                                                  .asset(
                                                                challengeJoinedUser
                                                                            ?.groupMembers?.isNotEmpty ??
                                                                        false
                                                                    ? ImagePathConstant
                                                                        .groupChat
                                                                    : ImagePathConstant
                                                                        .chat,
                                                                colorFilter:
                                                                    const ColorFilter
                                                                        .mode(
                                                                        white,
                                                                        BlendMode
                                                                            .srcIn),
                                                              ),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ]
                                                ])
                                              : (challengeJoinedUser
                                                          ?.chatArray?[index]
                                                          .notification !=
                                                      '')
                                                  ? Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 12),
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 8,
                                                                  right: 8,
                                                                  top: 4,
                                                                  bottom: 4),
                                                          decoration: BoxDecoration(
                                                              color: green
                                                                  .withOpacity(
                                                                      0.12),
                                                              border: Border.all(
                                                                  color:
                                                                      darkGreen,
                                                                  width: 1),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5)),
                                                          child: Text(
                                                            challengeJoinedUser
                                                                    ?.chatArray?[
                                                                        index]
                                                                    .notification ??
                                                                '',
                                                            style: TextThemeFile
                                                                .black9MediumPoppins(
                                                                    context),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : Container();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                            ],
                          )
                        : Container(),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              floatingActionButton: (challengeJoinedUser?.groupMembers?.isEmpty ??
                      false) /*if ? direct chat : group Chat*/
                  ? (challengeJoinedUser?.blocked ??
                          false) /* direct chat is block */
                      ? Container(
                          padding: const EdgeInsets.only(
                              left: 16, right: 16, top: 8, bottom: 8),
                          decoration: BoxDecoration(color: arrowBackground),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              //if {block by login user} else{ opposite user block }
                              if (challengeJoinedUser?.blockedBy
                                      ?.contains(userId) ??
                                  false) ...[
                                Text(
                                  '${StringConstant.youUnblocked} ${challengeJoinedUser?.oppositeUserName.toString().toUpperCase() ?? ''}. '
                                  '${StringConstant.sendMsgUnblock} ',
                                  textAlign: TextAlign.center,
                                  style: TextThemeFile.black13MediumPoppins(
                                      context),
                                ),
                                sb(10),
                                CustomButton(
                                    title: StringConstant.unblockUser
                                        .toUpperCase(),
                                    onPress: () {
                                      context
                                          .read<ChallengeChatCubit>()
                                          .unBlockChallengeChatUser(
                                              challengeJoinedUser?.sId ?? '',
                                              'unblock');
                                    },
                                    bgColor: transparent,
                                    borderRadius: 0,
                                    textStyle:
                                        TextThemeFile.blackBg14SemiBoldPoppins(
                                            context))
                              ] else ...[
                                Text(
                                  '${StringConstant.youCanNotSend} ${challengeJoinedUser?.oppositeUserName.toString().toUpperCase() ?? ''} ${StringConstant.dueToPrivacy}',
                                  textAlign: TextAlign.center,
                                  style: TextThemeFile.black13MediumPoppins(
                                      context),
                                ),
                              ]
                            ],
                          ),
                        )
                      : (challengeJoinedUser?.isAccepted ??
                              false) /*direct chat is accept from both user*/
                          ? InkWell(
                              onTap: () {
                                callNextScreenThen(
                                    context, AppRoute.winnerChallenge, (then) {
                                  page == 1;
                                  context
                                      .read<ChallengeChatCubit>()
                                      .userChatHistory(
                                          widget.challengeJoinedUser.sId ?? '',
                                          formData);
                                }, argument: {
                                  'userId':
                                      challengeJoinedUser?.oppositeUserId ?? ''
                                });
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 9, bottom: 9),
                                margin: const EdgeInsets.only(
                                    left: 16, right: 16, bottom: 8),
                                decoration: BoxDecoration(
                                  color: blackBg,
                                  borderRadius: BorderRadius.circular(68),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.emoji_events_outlined,
                                      color: white,
                                    ),
                                    sbw(3),
                                    Text(
                                      LocalizationService()
                                          .getString('challenge',
                                              StringConstant.challenge)
                                          .toUpperCase(),
                                      style: TextThemeFile.white12w600Poppins(
                                          context),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : ((challengeJoinedUser?.requestIgnored ?? false) ||
                                  (challengeJoinedUser?.chatExitedBy?.contains(challengeJoinedUser?.oppositeUserId) ??
                                      false)) /*direct chat if ? (join request is ignored || opposite user exit from the direct chat)*/
                              ? Container(
                                  padding: const EdgeInsets.only(
                                      left: 16, right: 16, top: 8),
                                  color: arrowBackground,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '${StringConstant.yourMsgSentRequest} ${challengeJoinedUser?.oppositeUserName.toString().toUpperCase() ?? ''} ${StringConstant.needsToAcceptChat}',
                                        textAlign: TextAlign.center,
                                        style:
                                            TextThemeFile.black13MediumPoppins(
                                                context),
                                      ),
                                      sb(7),
                                      CustomButton(
                                          title: LocalizationService()
                                              .getString('sendMsg',
                                                  StringConstant.sendMsg)
                                              .toUpperCase(),
                                          onPress: () {
                                            sendMessage(
                                                context,
                                                challengeJoinedUser
                                                        ?.oppositeUserProfilePhoto ??
                                                    '',
                                                challengeJoinedUser
                                                        ?.oppositeUserName ??
                                                    '',
                                                challengeJoinedUser
                                                        ?.oppositeSkillScore ??
                                                    '',
                                                challengeJoinedUser
                                                        ?.oppositeUserId ??
                                                    '');
                                          },
                                          bgColor: transparent,
                                          borderRadius: 0,
                                          textStyle: TextThemeFile
                                              .blackBg14SemiBoldPoppins(
                                                  context)),
                                      sb(10),
                                    ],
                                  ),
                                )
                              : (challengeJoinedUser?.chatArray?.last.fromUserId == userId &&
                                      !(challengeJoinedUser?.isAccepted ??
                                          true)) /*direct chat if(login user send chat request & opposite user till not accept request*/
                                  ? Container(
                                      padding: const EdgeInsets.only(
                                          left: 16,
                                          right: 16,
                                          top: 12,
                                          bottom: 12),
                                      decoration:
                                          BoxDecoration(color: arrowBackground),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            '${StringConstant.youCanSendMsg} ${challengeJoinedUser?.oppositeUserName.toString().toUpperCase() ?? ''} ${StringConstant.afterTheyAccept}',
                                            textAlign: TextAlign.center,
                                            style: TextThemeFile
                                                .black13MediumPoppins(context),
                                          ),
                                        ],
                                      ),
                                    )
                                  : ((challengeJoinedUser?.chatArray?.isNotEmpty ?? false) &&
                                          !(challengeJoinedUser?.isAccepted ??
                                              false) &&
                                          challengeJoinedUser?.chatArray?.last
                                                  .fromUserId !=
                                              userId) /*if(direct chat && chat is not accept && last message fromUserId != userid) view for accept ignore & block request*/
                                      ? Container(
                                          padding: const EdgeInsets.only(
                                              left: 10,
                                              right: 10,
                                              top: 12,
                                              bottom: 10),
                                          decoration: const BoxDecoration(
                                            color: white,
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '${challengeJoinedUser?.oppositeUserName ?? ''} ${LocalizationService().getString('hasRequested', StringConstant.hasRequested)}',
                                                style: TextThemeFile
                                                    .teamNameBlack12SemiBoldPoppins(
                                                        context),
                                              ),
                                              sb(10),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: InkWell(
                                                      onTap: () {
                                                        ignoreBottomSheet(
                                                            context,
                                                            challengeJoinedUser
                                                                    ?.sId ??
                                                                '');
                                                      },
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin: const EdgeInsets
                                                            .only(right: 8),
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 8,
                                                                bottom: 8),
                                                        decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color:
                                                                    arrowBackground,
                                                                width: 1),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                        child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'ignore',
                                                                  StringConstant
                                                                      .ignore)
                                                              .toUpperCase(),
                                                          style: TextThemeFile
                                                              .black12SemiBoldPoppins(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: InkWell(
                                                      onTap: () {
                                                        blockBottomSheet(
                                                            context,
                                                            challengeJoinedUser
                                                                    ?.sId ??
                                                                '');
                                                      },
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        margin: const EdgeInsets
                                                            .only(right: 8),
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 8,
                                                                bottom: 8),
                                                        decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color:
                                                                    arrowBackground,
                                                                width: 1),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                        child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'block',
                                                                  StringConstant
                                                                      .block)
                                                              .toUpperCase(),
                                                          style: TextThemeFile
                                                              .black12SemiBoldPoppins(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: InkWell(
                                                      onTap: () {
                                                        if (challengeJoinedUser
                                                                ?.groupMembers
                                                                ?.isEmpty ??
                                                            false) {
                                                          context
                                                              .read<
                                                                  ChallengeChatCubit>()
                                                              .acceptChallengeRequest(
                                                                  challengeJoinedUser
                                                                          ?.oppositeUserId ??
                                                                      '',
                                                                  'sAccept');
                                                        }
                                                      },
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 8,
                                                                bottom: 8),
                                                        decoration: BoxDecoration(
                                                            color: green,
                                                            border: Border.all(
                                                                color:
                                                                    arrowBackground,
                                                                width: 1),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                        child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'accept',
                                                                  StringConstant
                                                                      .accept)
                                                              .toUpperCase(),
                                                          style: TextThemeFile
                                                              .white12w600Poppins(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      : null
                  : (challengeJoinedUser?.groupMembers?.isNotEmpty ??
                          false) /*Group chat*/
                      ? (!(challengeJoinedUser?.onlyAdmin ?? false) && isUserAccepted(challengeJoinedUser?.groupMembers ?? [], userId ?? '')) ||
                              ((challengeJoinedUser?.onlyAdmin ?? false) &&
                                  (challengeJoinedUser?.groupMembers?.any((member) => member.userId == userId && (member.isAdmin ?? false) && (member.isAccepted ?? false)) ??
                                      false)) /*if((only admin can send message is not enable && login user is accept group request) || only admin can send message && login user is group admin and is accept group request )*/
                          ? InkWell(
                              onTap: () {
                                callNextScreenThen(
                                    context, AppRoute.winnerChallenge, (then) {
                                  page = 1;
                                  context
                                      .read<ChallengeChatCubit>()
                                      .userChatHistory(
                                          widget.challengeJoinedUser.sId ?? '',
                                          formData);
                                }, argument: {
                                  'userId':
                                      challengeJoinedUser?.oppositeUserId ?? '',
                                  'groupChatId': challengeJoinedUser?.sId
                                });
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 9, bottom: 9),
                                margin: const EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                  bottom: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: blackBg,
                                  borderRadius: BorderRadius.circular(68),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.emoji_events_outlined,
                                      color: white,
                                    ),
                                    sbw(3),
                                    Text(
                                      LocalizationService()
                                          .getString('challenge',
                                              StringConstant.challenge)
                                          .toUpperCase(),
                                      style: TextThemeFile.white12w600Poppins(
                                          context),
                                    )
                                  ],
                                ),
                              ),
                            )
                          : (!isUserAccepted(
                                  challengeJoinedUser?.groupMembers ?? [],
                                  userId ??
                                      '')) /*if(group member not accept group request) exit group & continue button*/
                              ? Container(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, top: 12, bottom: 10),
                                  decoration: const BoxDecoration(
                                    color: white,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (challengeJoinedUser?.groupMembers
                                              ?.any((member) =>
                                                  member.userId == userId) ??
                                          false)
                                        Text(
                                          '${challengeJoinedUser?.groupMembers?.firstWhere((member) => member.userId == userId).invitedBy.toString().toUpperCase() ?? ''} ${LocalizationService().getString('addedInGroup', StringConstant.addedInGroup)}',
                                          style: TextThemeFile
                                              .teamNameBlack12SemiBoldPoppins(
                                                  context),
                                        ),
                                      sb(10),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .exitChallengeChat(
                                                        challengeJoinedUser
                                                                ?.sId ??
                                                            '',
                                                        'exit');
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                    right: 8),
                                                padding: const EdgeInsets.only(
                                                    top: 8, bottom: 8),
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: arrowBackground,
                                                        width: 1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child: Text(
                                                  LocalizationService()
                                                      .getString(
                                                          'exitGroup',
                                                          StringConstant
                                                              .exitGroup)
                                                      .toUpperCase(),
                                                  style: TextThemeFile
                                                      .black12SemiBoldPoppins(
                                                          context),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .acceptChallengeGroupRequest(
                                                        challengeJoinedUser
                                                                ?.sId ??
                                                            '',
                                                        'gAccept');
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.only(
                                                    top: 8, bottom: 8),
                                                decoration: BoxDecoration(
                                                    color: green,
                                                    border: Border.all(
                                                        color: arrowBackground,
                                                        width: 1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child: Text(
                                                  LocalizationService()
                                                      .getString(
                                                          'continueButton',
                                                          StringConstant
                                                              .continueButton)
                                                      .toUpperCase(),
                                                  style: TextThemeFile
                                                      .white12w600Poppins(
                                                          context),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              : ((challengeJoinedUser?.onlyAdmin ?? false) &&
                                      (challengeJoinedUser?.groupMembers
                                              ?.any((member) => member.userId == userId && !(member.isAdmin ?? false)) ??
                                          false)) /*if(only admin can send message && login user is not group admin)*/
                                  ? Container(
                                      width: deviceWidth(context),
                                      padding: const EdgeInsets.only(
                                          left: 16,
                                          right: 16,
                                          top: 12,
                                          bottom: 12),
                                      decoration:
                                          BoxDecoration(color: arrowBackground),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            StringConstant.onlyAdminSendMsg,
                                            textAlign: TextAlign.center,
                                            style: TextThemeFile
                                                .black13MediumPoppins(context),
                                          ),
                                        ],
                                      ),
                                    )
                                  : null
                      : null,
            );
          },
        ),
      ),
    );
  }

  ignoreBottomSheet(BuildContext context, String chatId) {
    //context.read<ChallengeChatCubit>().ignoreChallengeRequest(challengeJoinedUserModel?.data?[index].sId??'','ignore');
    showModalBottomSheet(
        context: context,
        constraints: const BoxConstraints(maxWidth: double.infinity),
        isScrollControlled: true,
        builder: (builder) {
          return IgnoreRequestBottom(
            ignoreTap: () {
              pop(context);
              context
                  .read<ChallengeChatCubit>()
                  .ignoreChallengeRequest(chatId, 'ignore');
            },
            cancelTap: () {
              pop(context);
            },
          );
        });
  }

  blockBottomSheet(BuildContext context, String chatId) {
    //context.read<ChallengeChatCubit>().ignoreChallengeRequest(challengeJoinedUserModel?.data?[index].sId??'','ignore');
    showModalBottomSheet(
        context: context,
        constraints: const BoxConstraints(maxWidth: double.infinity),
        isScrollControlled: true,
        builder: (builder) {
          return BlockRequestBottomSheet(
            blockTap: () {
              pop(context);
              context
                  .read<ChallengeChatCubit>()
                  .blockChallengeChatUser(chatId, 'block');
            },
            cancelTap: () {
              pop(context);
            },
            blockUserName: challengeJoinedUser?.oppositeUserName ?? '',
          );
        });
  }

  joinContestBottomSheet(BuildContext parentContext, ChallengeChatState state,
      String amount, String contestId, List<String> teamId, String matchId) {
    showModalBottomSheet(
      context: parentContext,
      backgroundColor: transparent,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return CustomJoinContestBottomSheet(
          amount: int.parse(amount) * teamId.length,
          payableAmount: int.parse(amount) * teamId.length,
          discount: '0',
          joinTap: () async {
            String? balance =
                await AppPreference.getString(StringConstant.balance);
            if (double.parse(balance ?? '0') >=
                double.parse(amount) * teamId.length) {
              parentContext
                  .read<ChallengeChatCubit>()
                  .joinContest(teamId, contestId, amount, matchId);
            } else {
              callNextScreen(context, AppRoute.addCashViewPage);
            }
          },
        );
      },
    );
  }

  String formattedDate(String isoDateString) {
    if (isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }

    try {
      DateTime parsedDate = DateTime.parse(isoDateString)
          .toUtc()
          .add(const Duration(hours: 5, minutes: 30));
      DateFormat formatter = DateFormat('dd MMM yyyy');
      return formatter.format(parsedDate);
    } catch (e) {
      //print("error $e");
      return ''; // Handle parsing errors
    }
  }

  String formatDateInDDMMYYY(String isoDateString) {
    if (isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }

    try {
      DateTime parsedDate = DateTime.parse(isoDateString)
          .toUtc()
          .add(const Duration(hours: 5, minutes: 30));
      DateFormat formatter = DateFormat('dd MMM yyyy');
      return formatter.format(parsedDate);
    } catch (e) {
      //print("error $e");
      return ''; // Handle parsing errors
    }
  }

  String formatDate(String dateString) {
    try {
      DateTime inputDate = DateTime.parse(dateString)
          .toUtc()
          .add(const Duration(hours: 5, minutes: 30));
      DateTime now =
          DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30));

      if (inputDate.year == now.year &&
          inputDate.month == now.month &&
          inputDate.day == now.day) {
        return 'Today';
      } else {
        return DateFormat('EEE, d MMM').format(inputDate);
      }
    } catch (e) {
      return '';
    }
  }

  String formatTimeInAMPM(String dateString) {
    // Parse the UTC date and convert to IST by adding 5 hours 30 minutes
    DateTime utcDate = DateTime.parse(dateString).toUtc();
    DateTime istDate = utcDate.add(const Duration(hours: 5, minutes: 30));

    // Format to AM/PM time
    return DateFormat('hh:mm a').format(istDate);
  }

  bool isUserAccepted(List<GroupMembers> users, String myUserId) {
    final user = users.firstWhere(
      (user) => user.userId == myUserId,
      orElse: () => GroupMembers(
        isAccepted: false,
      ),
    );
    return (user.userId?.isNotEmpty ?? false) && (user.isAccepted ?? false);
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
