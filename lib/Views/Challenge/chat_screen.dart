import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_challenge_suggest_people_card.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/challenge_suggest_user_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Challenge/challenge_request_bottom_sheet.dart';
import 'package:fantasy_app/Views/Challenge/ignore_request_bottom.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';
import 'package:fantasy_app/main.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChallengeSuggestUserModel challengeSuggestUserModel =
      ChallengeSuggestUserModel();

  ChallengeJoinedUserModel challengeJoinedUserModel =
      ChallengeJoinedUserModel();

  final ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();

  int requestCount = 0;
  bool _isFabVisible = true;
  double _lastOffset = 0;
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    _scrollController.addListener(_toggleFabVisibility);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_toggleFabVisibility);
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleFabVisibility() {
    double currentOffset = _scrollController.offset;

    if (currentOffset > _lastOffset && _isFabVisible) {
      // Scrolling down
      setState(() {
        _isFabVisible = false;
      });
    } else if (currentOffset < _lastOffset && !_isFabVisible) {
      // Scrolling up
      setState(() {
        _isFabVisible = true;
      });
    }

    _lastOffset = currentOffset;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if (state is ChallengeApiCallingState) {
            context.read<ChallengeChatCubit>().getChatList();
            //context.read<ChallengeChatCubit>().initializeSocketConnectionForChatList();
          }
          if (state is ChallengeChatErrorState) {
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is ChallengeChatSucessState) {
            challengeSuggestUserModel = state.challengeSuggestUserModel;
            challengeJoinedUserModel = state.challengeJoinedUserModel;
            requestCount = countRequests(
                challengeJoinedUserModel.data ?? [], userId ?? '');
          }
          if (state is ChallengeRequestSendSucess) {
            showTopSnackBar(context, state.data.message, sucessToast);
            if (state.from == 'send') pop(context);
            context.read<ChallengeChatCubit>().getChatList();
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if (state is ChallengeChatInitial) {
              context.read<ChallengeChatCubit>().callApi();
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(
                  title: LocalizationService()
                      .getString('challenge', StringConstant.challenge),
                  actions: [
                    InkWell(
                        onTap: () {
                          callNextScreen(context, AppRoute.webView,
                              argument: {'screenName': '20'});
                        },
                        child: SvgPicture.asset(ImagePathConstant.info)),
                    sbw(16)
                  ],
                ),
              ),
              body: RefreshIndicator(
                onRefresh: () {
                  return _handleRefresh(context);
                },
                child: (state is ChallengeChatLoadingState)
                    ? CustomLoaderSkeleton(
                        widget: Container(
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
                    : Column(
                        children: [
                          Expanded(
                              child: SingleChildScrollView(
                            controller: _scrollController,
                            child: Column(
                              children: [
                                if (challengeJoinedUserModel.data?.isNotEmpty ??
                                    false) ...[
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: challengeJoinedUserModel
                                              .data?.length ??
                                          0,
                                      itemBuilder: (context, index) {
                                        int currentWin =
                                            challengeJoinedUserModel
                                                    .data?[index]
                                                    .currentWinCount ??
                                                0;
                                        int oppositeWin =
                                            challengeJoinedUserModel
                                                    .data?[index]
                                                    .oppositeWinCount ??
                                                0;
                                        bool isOppositeWinner = false;
                                        bool isCurrentWinner = false;
                                        if (currentWin > oppositeWin) {
                                          isCurrentWinner = true;
                                        } else if (oppositeWin > currentWin) {
                                          isOppositeWinner = true;
                                        } else {
                                          isOppositeWinner = false;
                                          isCurrentWinner = false;
                                        }
                                        return ((challengeJoinedUserModel
                                                            .data?[index]
                                                            .isAccepted ==
                                                        false &&
                                                    !(challengeJoinedUserModel
                                                            .data?[index]
                                                            .chatExitedBy
                                                            ?.contains(
                                                                challengeJoinedUserModel
                                                                    .data?[
                                                                        index]
                                                                    .oppositeUserId) ??
                                                        false)) &&
                                                (challengeJoinedUserModel
                                                        .data?[index]
                                                        .groupMembers
                                                        ?.isEmpty ??
                                                    false) &&
                                                (challengeJoinedUserModel
                                                        .data?[index]
                                                        .chatArray
                                                        ?.isNotEmpty ??
                                                    false) &&
                                                (challengeJoinedUserModel
                                                        .data?[index]
                                                        .chatArray
                                                        ?.last
                                                        .fromUserId !=
                                                    userId))
                                            ? Column(
                                                children: [
                                                  if (index == 0 &&
                                                      requestCount > 0) ...[
                                                    Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                              bottom: 5),
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: RichText(
                                                        text:
                                                            TextSpan(children: [
                                                          TextSpan(
                                                              text: LocalizationService()
                                                                  .getString(
                                                                      'requests',
                                                                      StringConstant
                                                                          .requests),
                                                              style: TextThemeFile
                                                                  .black16SemiBoldPoppins(
                                                                      context)),
                                                          TextSpan(
                                                              text:
                                                                  ' ($requestCount)',
                                                              style: TextThemeFile
                                                                  .activeText14Poppins(
                                                                      context))
                                                        ]),
                                                      ),
                                                    )
                                                  ],
                                                  InkWell(
                                                      onTap: () {
                                                        callNextScreenThen(
                                                            context,
                                                            AppRoute
                                                                .challengeChat,
                                                            (then) {
                                                          context
                                                              .read<
                                                                  ChallengeChatCubit>()
                                                              .callApi();
                                                        }, argument: {
                                                          'challengeJoinedUser':
                                                              challengeJoinedUserModel
                                                                  .data?[index]
                                                        });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                bottom: 12),
                                                        child: Card(
                                                          color: white,
                                                          elevation: 5,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(16),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          20,
                                                                      width: 20,
                                                                      decoration:
                                                                          const BoxDecoration(
                                                                              shape: BoxShape.circle),
                                                                      child:
                                                                          ClipOval(
                                                                        child: CachedNetworkImage(
                                                                            placeholder: (context, url) => Image.network(ImagePathConstant
                                                                                .networkImage2),
                                                                            errorWidget: (context, url, err) => Image.network(ImagePathConstant
                                                                                .networkImage2),
                                                                            imageUrl: (challengeJoinedUserModel.data?[index].groupMembers?.isEmpty ?? false)
                                                                                ? (challengeJoinedUserModel.data?[index].oppositeUserProfilePhoto ?? ImagePathConstant.networkImage2)
                                                                                : challengeJoinedUserModel.data?[index].groupImage ?? ImagePathConstant.networkImage2),
                                                                      ),
                                                                    ),
                                                                    sbw(10),
                                                                    Expanded(
                                                                      child:
                                                                          Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Row(
                                                                            children: [
                                                                              Expanded(
                                                                                child: Text(challengeJoinedUserModel.data?[index].oppositeUserName ?? '', softWrap: true, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextThemeFile.black10SemiBoldPoppins(context)),
                                                                              ),
                                                                              const SizedBox(width: 4),
                                                                              Text(formatDateTime(challengeJoinedUserModel.data?[index].createdAt ?? ''), style: TextThemeFile.activeText12MediumPoppins(context)),
                                                                            ],
                                                                          ),
                                                                          Row(
                                                                            children: [
                                                                              Expanded(
                                                                                child: Text(challengeJoinedUserModel.data?[index].lastMessage ?? '', maxLines: 1, softWrap: true, overflow: TextOverflow.ellipsis, style: TextThemeFile.activeText12MediumPoppins(context)),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                    sbw(10),
                                                                    InkWell(
                                                                      onTap:
                                                                          () {
                                                                        ignoreBottomSheet(
                                                                            context,
                                                                            challengeJoinedUserModel.data?[index].sId ??
                                                                                '',
                                                                            state);
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration: BoxDecoration(
                                                                            borderRadius:
                                                                                BorderRadius.circular(5),
                                                                            border: Border.all(color: arrowBackground, width: 1)),
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .close,
                                                                          color:
                                                                              black.withOpacity(0.5),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    sbw(12),
                                                                    InkWell(
                                                                      onTap:
                                                                          () {
                                                                        if (state
                                                                            is! ChallengeChatLoadingState) {
                                                                          context.read<ChallengeChatCubit>().acceptChallengeRequest(
                                                                              challengeJoinedUserModel.data?[index].oppositeUserId ?? '',
                                                                              'sAccept');
                                                                        }
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        decoration: BoxDecoration(
                                                                            color:
                                                                                green,
                                                                            borderRadius:
                                                                                BorderRadius.circular(5),
                                                                            border: Border.all(color: transparent, width: 1)),
                                                                        child:
                                                                            const Icon(
                                                                          CupertinoIcons
                                                                              .checkmark_alt,
                                                                          color:
                                                                              white,
                                                                        ),
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      )),
                                                ],
                                              )
                                            : InkWell(
                                                overlayColor: WidgetStateColor
                                                    .transparent,
                                                onTap: () {
                                                  callNextScreenThen(context,
                                                      AppRoute.challengeChat,
                                                      (then) {
                                                    context
                                                        .read<
                                                            ChallengeChatCubit>()
                                                        .callApi();
                                                  }, argument: {
                                                    'challengeJoinedUser':
                                                        challengeJoinedUserModel
                                                            .data?[index]
                                                  });
                                                },
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: white,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                12),
                                                        border: GradientBoxBorder(
                                                            gradient: (challengeJoinedUserModel
                                                                            .data?[
                                                                                index]
                                                                            .unreadCount ??
                                                                        0) >
                                                                    0
                                                                ? const LinearGradient(
                                                                    colors: [
                                                                        skillScoreGradient2,
                                                                        skillScoreGradient1
                                                                      ])
                                                                : LinearGradient(
                                                                    colors: [
                                                                        arrowBackground,
                                                                        arrowBackground
                                                                      ]))),
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .fromLTRB(
                                                          16, 10, 16, 16),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Container(
                                                                height: 35,
                                                                width: 35,
                                                                decoration: const BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle),
                                                                child: ClipOval(
                                                                  child: CachedNetworkImage(
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      placeholder: (context,
                                                                              url) =>
                                                                          Image.network(ImagePathConstant
                                                                              .networkImage2),
                                                                      errorWidget: (context,
                                                                              url,
                                                                              err) =>
                                                                          Image.network(ImagePathConstant
                                                                              .networkImage2),
                                                                      imageUrl: (challengeJoinedUserModel.data?[index].groupMembers?.isEmpty ??
                                                                              false)
                                                                          ? (challengeJoinedUserModel.data?[index].oppositeUserProfilePhoto ??
                                                                              ImagePathConstant.networkImage2)
                                                                          : challengeJoinedUserModel.data?[index].groupImage ?? ImagePathConstant.networkImage2),
                                                                ),
                                                              ),
                                                              sbw(10),
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        challengeJoinedUserModel.data?[index].groupMembers?.isEmpty ??
                                                                                false
                                                                            ? Expanded(
                                                                                child: Text(challengeJoinedUserModel.data?[index].oppositeUserName ?? '', style: TextThemeFile.black10SemiBoldPoppins(context)),
                                                                              )
                                                                            : Expanded(
                                                                                child: Text(challengeJoinedUserModel.data?[index].groupTitle ?? '', style: TextThemeFile.black10SemiBoldPoppins(context)),
                                                                              ),
                                                                        challengeJoinedUserModel.data?[index].muteFor?.contains(userId) ??
                                                                                false
                                                                            ? SvgPicture.asset(
                                                                                ImagePathConstant.unMuteIcon,
                                                                                colorFilter: const ColorFilter.mode(activeText, BlendMode.srcIn),
                                                                                height: 20,
                                                                                width: 20,
                                                                              )
                                                                            : Container(),
                                                                        sbw(5),
                                                                        ((challengeJoinedUserModel.data?[index].unreadCount ?? 0) >
                                                                                0)
                                                                            ? Container(
                                                                                alignment: Alignment.center,
                                                                                padding: const EdgeInsets.all(5),
                                                                                decoration: const BoxDecoration(shape: BoxShape.circle, color: mainColor2),
                                                                                child: Text(
                                                                                  '${challengeJoinedUserModel.data?[index].unreadCount ?? 0}',
                                                                                  style: TextThemeFile.white10Medium(context),
                                                                                ),
                                                                              )
                                                                            : Container()
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        Expanded(
                                                                          child: Text(
                                                                              maxLines: 1,
                                                                              softWrap: true,
                                                                              overflow: TextOverflow.ellipsis,
                                                                              challengeJoinedUserModel.data?[index].lastMessage ?? '',
                                                                              style: TextThemeFile.activeText12MediumPoppins(context)),
                                                                        ),
                                                                        sbw(4),
                                                                        Text(
                                                                            formatDateTime(challengeJoinedUserModel.data?[index].chatArray?.last.createdAt ??
                                                                                ''),
                                                                            style:
                                                                                TextThemeFile.activeText12MediumPoppins(context)),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          if (challengeJoinedUserModel
                                                                  .data?[index]
                                                                  .isAccepted ??
                                                              false) ...[
                                                            sb(12),
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                horizontal: 16,
                                                                vertical: 8,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            6),
                                                                gradient: const LinearGradient(
                                                                    end: Alignment
                                                                        .centerRight,
                                                                    colors: [
                                                                      bodyBg,
                                                                      selectPlayerShadow1
                                                                    ],
                                                                    stops: [
                                                                      0.2,
                                                                      1.0
                                                                    ]),
                                                              ),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Expanded(
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Expanded(
                                                                          child:
                                                                              Row(
                                                                            children: [
                                                                              if (isOppositeWinner) ...[
                                                                                const Icon(
                                                                                  Icons.emoji_events_outlined,
                                                                                  color: scoreBoardPlayerCardBg,
                                                                                  size: 20,
                                                                                ),
                                                                                sbw(4),
                                                                              ],
                                                                              Expanded(
                                                                                child: Text(
                                                                                  challengeJoinedUserModel.data?[index].oppositeUserName ?? '',
                                                                                  maxLines: 1,
                                                                                  style: TextThemeFile.black10SemiBoldPoppins(context),
                                                                                  softWrap: true,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                        sbw(8),
                                                                        Text(
                                                                          challengeJoinedUserModel.data?[index].oppositeWinCount.toString() ??
                                                                              '0',
                                                                          style:
                                                                              TextThemeFile.black10SemiBoldPoppins(context),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  sbw(15),
                                                                  Container(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            6),
                                                                    decoration: const BoxDecoration(
                                                                        color:
                                                                            mainColor,
                                                                        shape: BoxShape
                                                                            .circle),
                                                                    child: Text(
                                                                        StringConstant
                                                                            .vs,
                                                                        style: TextThemeFile.white8w600Poppins(
                                                                            context)),
                                                                  ),
                                                                  sbw(15),
                                                                  Expanded(
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Text(
                                                                          challengeJoinedUserModel.data?[index].currentWinCount.toString() ??
                                                                              '0',
                                                                          style:
                                                                              TextThemeFile.black10SemiBoldPoppins(context),
                                                                        ),
                                                                        sbw(8),
                                                                        Row(
                                                                          children: [
                                                                            Text(StringConstant.you,
                                                                                style: TextThemeFile.black10SemiBoldPoppins(context)),
                                                                            if (isCurrentWinner) ...[
                                                                              sbw(4),
                                                                              const Icon(
                                                                                Icons.emoji_events_outlined,
                                                                                color: scoreBoardPlayerCardBg,
                                                                                size: 20,
                                                                              ),
                                                                            ],
                                                                          ],
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                          ] else ...[
                                                            if (challengeJoinedUserModel
                                                                    .data?[
                                                                        index]
                                                                    .groupMembers
                                                                    ?.isEmpty ??
                                                                false) ...[
                                                              sb(10),
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                  horizontal:
                                                                      16,
                                                                  vertical: 8,
                                                                ),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              6),
                                                                  gradient: const LinearGradient(
                                                                      end: Alignment
                                                                          .centerRight,
                                                                      colors: [
                                                                        bodyBg,
                                                                        myMatchCardBg
                                                                      ],
                                                                      stops: [
                                                                        0.2,
                                                                        1.0
                                                                      ]),
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Container(
                                                                      padding:
                                                                          const EdgeInsets
                                                                              .all(
                                                                              6),
                                                                      decoration: const BoxDecoration(
                                                                          color:
                                                                              activeText,
                                                                          shape:
                                                                              BoxShape.circle),
                                                                      child: Text(
                                                                          StringConstant
                                                                              .vs,
                                                                          style:
                                                                              TextThemeFile.white8w600Poppins(context)),
                                                                    ),
                                                                    sbw(8),
                                                                    Text(
                                                                        StringConstant
                                                                            .noChatsBet,
                                                                        style: TextThemeFile.activeText12MediumPoppins(
                                                                            context)),
                                                                  ],
                                                                ),
                                                              ),
                                                            ]
                                                          ],
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                      },
                                    ),
                                  ),
                                ],
                                if (challengeSuggestUserModel
                                        .data?.isNotEmpty ??
                                    false) ...[
                                  Container(
                                      padding: const EdgeInsets.all(16),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            LocalizationService().getString(
                                                'suggestedPeople',
                                                StringConstant.suggestedPeople),
                                            style: TextThemeFile
                                                .black16SemiBoldPoppins(
                                                    context),
                                          ),
                                          InkWell(
                                              //overlayColor: WidgetStateColor.transparent,
                                              onTap: () {
                                                callNextScreenThen(context,
                                                    AppRoute.suggestPeople,
                                                    (then) {
                                                  context
                                                      .read<
                                                          ChallengeChatCubit>()
                                                      .getChatList();
                                                });
                                              },
                                              child: Text(
                                                LocalizationService().getString(
                                                    'viewAll',
                                                    StringConstant.viewAll),
                                                style: TextThemeFile
                                                    .blackBg14SemiBoldPoppins(
                                                        context),
                                              )),
                                        ],
                                      )),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: challengeSuggestUserModel
                                            .data?.length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      return CustomChallengeSuggestPeopleCard(
                                          profileImageUrl: challengeSuggestUserModel
                                                  .data?[index].profilePhoto ??
                                              ImagePathConstant.networkImage2,
                                          skillScore: challengeSuggestUserModel
                                                  .data?[index].skillScore ??
                                              '',
                                          messageOnTap: () {
                                            sendMessage(
                                                context,
                                                challengeSuggestUserModel
                                                        .data?[index]
                                                        .profilePhoto ??
                                                    ImagePathConstant
                                                        .networkImage2,
                                                challengeSuggestUserModel
                                                        .data?[index]
                                                        .username ??
                                                    '',
                                                challengeSuggestUserModel
                                                        .data?[index]
                                                        .skillScore ??
                                                    '--',
                                                challengeSuggestUserModel
                                                        .data?[index].sId ??
                                                    '');
                                          },
                                          onTap: () {
                                            callNextScreen(
                                                context, AppRoute.winnerProfile,
                                                argument: {
                                                  'userId':
                                                      challengeSuggestUserModel
                                                          .data?[index].sId,
                                                  'sportList':
                                                      StringConstant.sportIds
                                                });
                                          },
                                          userName: challengeSuggestUserModel
                                                  .data?[index].username ??
                                              '');
                                    },
                                  )
                                ]
                              ],
                            ),
                          ))
                        ],
                      ),
              ),
              floatingActionButton: (_isFabVisible)
                  ? FloatingActionButton(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      onPressed: () {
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
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      sb(10),
                                      CustomListTile(
                                        onTap: () {
                                          pop(context);
                                          callNextScreenThen(context,
                                              AppRoute.challengeCreateChat,
                                              (then) {
                                            context
                                                .read<ChallengeChatCubit>()
                                                .callApi();
                                          }, argument: {'from': '1'});
                                        },
                                        title: LocalizationService().getString(
                                            'directChallenge',
                                            StringConstant.directChallenge),
                                        titleTextStyle:
                                            TextThemeFile.black14MediumPoppins(
                                                context),
                                        leadingIconPath:
                                            ImagePathConstant.directChat,
                                      ),
                                      sb(5),
                                      divider(),
                                      CustomListTile(
                                        onTap: () {
                                          pop(context);
                                          callNextScreenThen(context,
                                              AppRoute.challengeCreateChat,
                                              (then) {
                                            context
                                                .read<ChallengeChatCubit>()
                                                .callApi();
                                          }, argument: {'from': '2'});
                                        },
                                        title: LocalizationService().getString(
                                            'createGroup',
                                            StringConstant.createGroup),
                                        titleTextStyle:
                                            TextThemeFile.black14MediumPoppins(
                                                context),
                                        leadingIconPath:
                                            ImagePathConstant.groupChat,
                                      ),
                                      sb(10),
                                    ],
                                  ));
                            });
                      },
                      backgroundColor: blackBg,
                      child: const Icon(
                        Icons.add_circle_outline_outlined,
                        color: white,
                      ),
                    )
                  : null,
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleRefresh(BuildContext context) async {
    // Simulate network fetch or database query
    await Future.delayed(const Duration(seconds: 1));
    // Update the list of items and refresh the UI
    context.read<ChallengeChatCubit>().callApi();
  }

  String formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString)
          .toUtc()
          .add(const Duration(hours: 5, minutes: 30));
      DateTime now =
          DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30));

      // Check if the date is the current day in IST
      bool isToday = dateTime.year == now.year &&
          dateTime.month == now.month &&
          dateTime.day == now.day;

      if (isToday) {
        // If it's today, return the time in AM/PM format
        return DateFormat('hh:mm a').format(dateTime);
      } else {
        // If it's not today, return the date in dd/MM/yy format
        return DateFormat('dd/MM/yy').format(dateTime);
      }
    } catch (e) {
      return '';
    }
  }

  int countRequests(List<ChallengeJoinedUser> arrayList, String userId) {
    return arrayList
        .where((item) =>
            item.isAccepted == false &&
            (item.groupMembers?.isEmpty ?? false) &&
            (item.chatArray?.isNotEmpty ?? false) &&
            item.chatArray?.last.fromUserId != userId)
        .length;
  }

  ignoreBottomSheet(
      BuildContext context, String chatId, ChallengeChatState state) {
    showModalBottomSheet(
        context: context,
        constraints: const BoxConstraints(maxWidth: double.infinity),
        isScrollControlled: true,
        builder: (builder) {
          return IgnoreRequestBottom(
            ignoreTap: () {
              if (state is! ChallengeChatLoadingState) {
                pop(context);
                context
                    .read<ChallengeChatCubit>()
                    .ignoreChallengeRequest(chatId, 'ignore');
              }
            },
            cancelTap: () {
              pop(context);
            },
          );
        });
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
