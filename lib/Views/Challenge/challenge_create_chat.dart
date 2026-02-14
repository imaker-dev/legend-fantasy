import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_challenge_suggest_people_card.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/challenge_suggest_user_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Challenge/challenge_request_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';

class ChallengeCreateChat extends StatefulWidget {
  final String from;
  final String? chatId;

  const ChallengeCreateChat({super.key, required this.from, this.chatId});

  @override
  State<ChallengeCreateChat> createState() => _ChallengeCreateChatState();
}

class _ChallengeCreateChatState extends State<ChallengeCreateChat>
    with SingleTickerProviderStateMixin {
  final searchController = TextEditingController();
  final contactSearchController = TextEditingController();

  //from ==1 == directChat
  bool isCancelVisible = false;
  ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();
  ChallengeSuggestUserModel? challengeSuggestUserModel;
  ChallengeSuggestUserModel? challengeSuggestUserFilter;
  late TabController tabController;
  List<UserData> grpMember = [];
  List<String> selectedMemberIds = [];
  String selectMemberId = '';

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    super.initState();
    tabController = TabController(vsync: this, length: 2);
    tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if (state is ChallengeChatErrorState) {
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is ChallengeChatSucessState) {
            challengeSuggestUserModel = state.challengeSuggestUserModel;
            challengeSuggestUserFilter = state.challengeSuggestUserModel;
          }
          if (state is ChallengeFilterContact) {
            challengeSuggestUserModel = state.challengeSuggestUserModel;
            //challengeSuggestUserFilter=state.challengeSuggestUserModel;
          }
          if (state is ChallengeSelectGroupMember) {
            selectMemberId = state.selectMemberId;
            if (selectedMemberIds.contains(selectMemberId)) {
              selectedMemberIds.remove(state.selectMemberId);
              grpMember.remove(state.userData);
            } else {
              selectedMemberIds.add(state.selectMemberId);
              grpMember.add(state.userData);
            }
          }
          if (state is ChallengeRequestSendSucess) {
            showTopSnackBar(context, state.data.message, sucessToast);
            pop(context);
          }
          if (state is ChallengeChatAddMemberState) {
            showTopSnackBar(context,
                state.challengeJoinedUserModel.message ?? '', sucessToast);
            pop(context, data: 'add');
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if (state is ChallengeChatInitial) {
              context.read<ChallengeChatCubit>().getContacts(context);
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title: '',
                    titleWidget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.from == '1'
                              ? LocalizationService()
                                  .getString('directChallenge',
                                      StringConstant.directChallenge)
                                  .toUpperCase()
                              : (widget.chatId == null)
                                  ? LocalizationService()
                                      .getString('createGroup',
                                          StringConstant.createGroup)
                                      .toUpperCase()
                                  : LocalizationService()
                                      .getString('addToGroup',
                                          StringConstant.addToGroup)
                                      .toUpperCase(),
                          style: TextThemeFile.white18BoldKunnari(context),
                        ),
                        if (widget.from == '2') ...[
                          sb(3),
                          Text(
                            grpMember.isEmpty
                                ? LocalizationService().getString(
                                    'selectOneParticipant',
                                    StringConstant.selectOneParticipant)
                                : '${grpMember.length}/${StringConstant.challengeGroupMemberSize} Selected',
                            style: TextThemeFile.white12MediumPoppins(context),
                          )
                        ]
                      ],
                    ),
                    leadingIcon: const CircleAvatar(
                      radius: 24,
                      backgroundColor: transparent,
                      child: Icon(
                        Icons.close,
                        color: white,
                        size: 28,
                      ),
                    ),
                  )),
              body: Column(
                children: [
                  if (widget.from == '1') ...[
                    Container(
                      decoration: BoxDecoration(
                          color: arrowBackground,
                          borderRadius: BorderRadius.circular(5)),
                      padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                      margin: const EdgeInsets.only(
                          left: 16, right: 16, top: 10, bottom: 0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: black.withOpacity(0.5),
                          ),
                          sbw(5),
                          Expanded(
                            child: TextFormField(
                              controller: searchController,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: LocalizationService().getString(
                                      'searchOnLegend',
                                      StringConstant.searchOnLegend),
                                  contentPadding: EdgeInsets.zero),
                              onChanged: (String? val) {
                                if (val != null && (val.isNotEmpty)) {
                                  isCancelVisible = true;
                                  context
                                      .read<ChallengeChatCubit>()
                                      .searchUser(searchController.text);
                                } else {
                                  isCancelVisible = false;
                                  setState(() {});
                                }
                              },
                              //style: TextThemeFile.black9MediumPoppins(context),
                            ),
                          ),
                          sbw(5),
                          if (isCancelVisible)
                            InkWell(
                                onTap: () {
                                  searchController.text = "";
                                  isCancelVisible = false;
                                },
                                child: Icon(
                                  Icons.cancel_outlined,
                                  color: black.withOpacity(0.8),
                                )),
                        ],
                      ),
                    ),
                  ] else ...[
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      child: grpMember.isNotEmpty
                          ? Container(
                              alignment: Alignment.centerLeft,
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 16),
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  //    crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children:
                                      List.generate(grpMember.length, (index) {
                                    return Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      width: 60,
                                      child: Column(
                                        children: [
                                          Stack(
                                            children: [
                                              Container(
                                                height: 50,
                                                width: 50,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(
                                                  child: CachedNetworkImage(
                                                    fit: BoxFit.fill,
                                                    imageUrl: grpMember[index]
                                                            .profilePhoto ??
                                                        ImagePathConstant
                                                            .networkImage2,
                                                    errorWidget: (context, url,
                                                            error) =>
                                                        Image.network(
                                                            ImagePathConstant
                                                                .networkImage2),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                right: 0,
                                                child: InkWell(
                                                  onTap: () {
                                                    context
                                                        .read<
                                                            ChallengeChatCubit>()
                                                        .selectGroupMember(
                                                            grpMember[index]
                                                                    .sId ??
                                                                '',
                                                            grpMember[index]);
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(2),
                                                    decoration:
                                                        const BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            color: blackBg),
                                                    child: const Icon(
                                                      Icons.close,
                                                      color: white,
                                                      size: 12,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          Text(
                                            grpMember[index].username ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            softWrap: true,
                                            style: TextThemeFile
                                                .black12NormalPoppins(context),
                                          )
                                        ],
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    )
                  ],
                  if (!isCancelVisible)
                    Container(
                      margin:
                          const EdgeInsets.only(left: 16, right: 16, top: 10),
                      height: deviceHeight(context) * 0.05,
                      width: deviceWidth(context),
                      decoration: BoxDecoration(
                          color: arrowBackground,
                          borderRadius: BorderRadius.circular(5)),
                      child: TabBar(
                          controller: tabController,
                          //physics: NeverScrollableScrollPhysics(),
                          dividerColor: white,
                          overlayColor: WidgetStateProperty.all(transparent),
                          // Remove padding
                          labelPadding: EdgeInsets.zero,
                          // Remove extra label padding
                          indicatorPadding: EdgeInsets.zero,
                          // Remove indicator padding
                          indicator: ShapeDecoration(
                            color: mainColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelColor: white,
                          unselectedLabelColor: activeText,
                          tabs: [
                            Tab(
                              child: Container(
                                width: double
                                    .infinity, // Ensures full width of the tab
                                alignment: Alignment.center,
                                child: Text(
                                  LocalizationService().getString(
                                      'contacts', StringConstant.contacts),
                                ),
                              ),
                            ),
                            Tab(
                              child: Container(
                                width: double
                                    .infinity, // Ensures full width of the tab
                                alignment: Alignment.center,
                                child: Text(LocalizationService().getString(
                                    'friends', StringConstant.friends)),
                              ),
                            ),
                          ]),
                    ),
                  if (tabController.index == 0 &&
                      widget.from == '2' &&
                      (state is! ChallengeChatLoadingState) &&
                      (state is! ChallengeChatInitial))
                    Container(
                      decoration: BoxDecoration(
                          color: arrowBackground,
                          borderRadius: BorderRadius.circular(5)),
                      padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                      margin: const EdgeInsets.only(
                          left: 16, right: 16, top: 10, bottom: 0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: black.withOpacity(0.5),
                          ),
                          sbw(5),
                          Expanded(
                            child: TextFormField(
                              controller: contactSearchController,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: LocalizationService().getString(
                                      'searchOnLegend',
                                      StringConstant.searchOnLegend),
                                  contentPadding: EdgeInsets.zero),
                              onChanged: (String? val) {
                                if (val != null && (val.isNotEmpty)) {
                                  //isCancelVisible = true;
                                  context
                                      .read<ChallengeChatCubit>()
                                      .searchContacts(
                                          contactSearchController.text,
                                          challengeSuggestUserFilter ??
                                              ChallengeSuggestUserModel());
                                } else {
                                  context
                                      .read<ChallengeChatCubit>()
                                      .searchContacts(
                                          contactSearchController.text,
                                          challengeSuggestUserFilter ??
                                              ChallengeSuggestUserModel());
                                }
                              },
                            ),
                          ),
                          sbw(5),
                          if (isCancelVisible)
                            InkWell(
                                onTap: () {
                                  searchController.text = "";
                                },
                                child: Icon(
                                  Icons.cancel_outlined,
                                  color: black.withOpacity(0.8),
                                )),
                        ],
                      ),
                    ),
                  sb(5),
                  (!isCancelVisible)
                      ? Expanded(
                          child: TabBarView(
                          controller: tabController,
                          children: [
                            Container(
                              child: (state is ChallengeChatLoadingState) ||
                                      (state is ChallengeChatInitial)
                                  ? CustomLoaderSkeleton(
                                      padding: EdgeInsets.zero,
                                      separatorBuilderHeight: 0,
                                      widget: Container(
                                        height: 65,
                                        padding: const EdgeInsets.only(
                                            left: 16,
                                            right: 16,
                                            top: 12,
                                            bottom: 12),
                                        decoration: BoxDecoration(
                                            border: Border(
                                                bottom: BorderSide(
                                                    color: arrowBackground,
                                                    width: 1)),
                                            color: white.withOpacity(0.2)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 40,
                                                  width: 40,
                                                  decoration:
                                                      const BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: devinderColor),
                                                ),
                                                sbw(8),
                                                Expanded(
                                                    child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 15,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          color: devinderColor
                                                              .withOpacity(
                                                                  0.5)),
                                                    ),
                                                    sb(5),
                                                    Container(
                                                      height: 15,
                                                      width:
                                                          deviceWidth(context) *
                                                              0.5,
                                                      decoration: BoxDecoration(
                                                          color: devinderColor
                                                              .withOpacity(
                                                                  0.5)),
                                                    ),
                                                  ],
                                                )),
                                                sbw(8),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  decoration:
                                                      const BoxDecoration(
                                                          color: devinderColor),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      listLength: 8)
                                  : (challengeSuggestUserModel
                                              ?.data?.isNotEmpty ??
                                          false)
                                      ? ListView.builder(
                                          itemCount: challengeSuggestUserModel
                                                  ?.data?.length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            return CustomChallengePeopleCard(
                                              profileImageUrl:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .profilePhoto ??
                                                      ImagePathConstant
                                                          .networkImage2,
                                              skillScore:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .skillScore ??
                                                      '',
                                              onTap: () {
                                                if (challengeSuggestUserModel
                                                        ?.data?[index]
                                                        .chatExist ??
                                                    false) {
                                                  callNextScreenThen(context,
                                                      AppRoute.challengeChat,
                                                      (then) {
                                                    pop(context);
                                                  }, argument: {
                                                    'challengeJoinedUser': ChallengeJoinedUser(
                                                        sId:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .chatId ??
                                                                '',
                                                        oppositeUserName:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .username ??
                                                                '',
                                                        groupMembers: [])
                                                  });
                                                } else {
                                                  sendMessage(
                                                      context,
                                                      state,
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .profilePhoto ??
                                                          ImagePathConstant
                                                              .networkImage2,
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .username ??
                                                          '',
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .skillScore ??
                                                          '--',
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .sId ??
                                                          '');
                                                }
                                              },
                                              userName:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .username ??
                                                      '',
                                              isGroupChat: widget.from == '2'
                                                  ? true
                                                  : false,
                                              selectMember: (String memberId) {
                                                context
                                                    .read<ChallengeChatCubit>()
                                                    .selectGroupMember(
                                                        memberId,
                                                        challengeSuggestUserModel
                                                                    ?.data?[
                                                                index] ??
                                                            UserData());
                                              },
                                              userData:
                                                  challengeSuggestUserModel
                                                          ?.data?[index] ??
                                                      UserData(),
                                              checkBoxValue:
                                                  selectedMemberIds.contains(
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .sId ??
                                                          ''),
                                              selectedMemberLength:
                                                  selectedMemberIds.length,
                                            );
                                          },
                                        )
                                      : noDataFound(LocalizationService()
                                          .getString('noResultFound',
                                              StringConstant.noResultFound)),
                            ),
                            Container(
                              child: (state is ChallengeChatLoadingState) ||
                                      (state is ChallengeChatInitial)
                                  ? CustomLoaderSkeleton(
                                      padding: EdgeInsets.zero,
                                      separatorBuilderHeight: 0,
                                      widget: Container(
                                        height: 65,
                                        padding: const EdgeInsets.only(
                                            left: 16,
                                            right: 16,
                                            top: 12,
                                            bottom: 12),
                                        decoration: BoxDecoration(
                                            //borderRadius: BorderRadius.circular(16),
                                            border: Border(
                                                bottom: BorderSide(
                                                    color: arrowBackground,
                                                    width: 1)),
                                            color: white.withOpacity(0.2)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 40,
                                                  width: 40,
                                                  decoration:
                                                      const BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color: devinderColor),
                                                ),
                                                sbw(8),
                                                Expanded(
                                                    child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 15,
                                                      width: 60,
                                                      decoration: BoxDecoration(
                                                          color: devinderColor
                                                              .withOpacity(
                                                                  0.5)),
                                                    ),
                                                    sb(5),
                                                    Container(
                                                      height: 15,
                                                      width:
                                                          deviceWidth(context) *
                                                              0.5,
                                                      decoration: BoxDecoration(
                                                          color: devinderColor
                                                              .withOpacity(
                                                                  0.5)),
                                                    ),
                                                  ],
                                                )),
                                                sbw(8),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  decoration:
                                                      const BoxDecoration(
                                                          color: devinderColor),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      listLength: 8)
                                  : (challengeSuggestUserModel
                                              ?.data?.isNotEmpty ??
                                          false)
                                      ? ListView.builder(
                                          itemCount: 0,
                                          itemBuilder: (context, index) {
                                            return CustomChallengePeopleCard(
                                              profileImageUrl:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .profilePhoto ??
                                                      ImagePathConstant
                                                          .networkImage2,
                                              skillScore:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .skillScore ??
                                                      '',
                                              onTap: () {
                                                if (challengeSuggestUserModel
                                                        ?.data?[index]
                                                        .chatExist ??
                                                    false) {
                                                  callNextScreenThen(context,
                                                      AppRoute.challengeChat,
                                                      (then) {
                                                    pop(context);
                                                  }, argument: {
                                                    'challengeJoinedUser': ChallengeJoinedUser(
                                                        sId:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .chatId ??
                                                                '',
                                                        oppositeUserName:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .username ??
                                                                '',
                                                        groupMembers: [])
                                                  });
                                                } else {
                                                  sendMessage(
                                                      context,
                                                      state,
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .profilePhoto ??
                                                          ImagePathConstant
                                                              .networkImage2,
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .username ??
                                                          '',
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .skillScore ??
                                                          '--',
                                                      challengeSuggestUserModel
                                                              ?.data?[index]
                                                              .sId ??
                                                          '');
                                                }
                                              },
                                              userName:
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .username ??
                                                      '',
                                              isGroupChat: false,
                                              selectMember:
                                                  (String memberId) {},
                                              checkBoxValue: false,
                                              userData:
                                                  challengeSuggestUserModel
                                                          ?.data?[index] ??
                                                      UserData(),
                                              selectedMemberLength:
                                                  selectedMemberIds.length,
                                            );
                                          },
                                        )
                                      : noDataFound(LocalizationService()
                                          .getString('noResultFound',
                                              StringConstant.noResultFound)),
                            ),
                            //Container()
                          ],
                        ))
                      : Expanded(
                          child: (state is ChallengeChatLoadingState)
                              ? CustomLoaderSkeleton(
                                  padding: EdgeInsets.zero,
                                  separatorBuilderHeight: 0,
                                  widget: Container(
                                    height: 65,
                                    padding: const EdgeInsets.only(
                                        left: 16,
                                        right: 16,
                                        top: 12,
                                        bottom: 12),
                                    decoration: BoxDecoration(
                                        //borderRadius: BorderRadius.circular(16),
                                        border: Border(
                                            bottom: BorderSide(
                                                color: arrowBackground,
                                                width: 1)),
                                        color: white.withOpacity(0.2)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                            sbw(8),
                                            Expanded(
                                                child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: 15,
                                                  width: 60,
                                                  decoration: BoxDecoration(
                                                      color: devinderColor
                                                          .withOpacity(0.5)),
                                                ),
                                                sb(5),
                                                Container(
                                                  height: 15,
                                                  width: deviceWidth(context) *
                                                      0.5,
                                                  decoration: BoxDecoration(
                                                      color: devinderColor
                                                          .withOpacity(0.5)),
                                                ),
                                              ],
                                            )),
                                            sbw(8),
                                            Container(
                                              height: 25,
                                              width: 60,
                                              decoration: const BoxDecoration(
                                                  color: devinderColor),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  listLength: 8)
                              : (challengeSuggestUserModel?.data?.isNotEmpty ??
                                      false)
                                  ? ListView.builder(
                                      itemCount: challengeSuggestUserModel
                                              ?.data?.length ??
                                          0,
                                      itemBuilder: (context, index) {
                                        return CustomChallengePeopleCard(
                                          profileImageUrl:
                                              challengeSuggestUserModel
                                                      ?.data?[index]
                                                      .profilePhoto ??
                                                  ImagePathConstant
                                                      .networkImage2,
                                          skillScore: challengeSuggestUserModel
                                                  ?.data?[index].skillScore ??
                                              '',
                                          onTap: () {
                                            if (challengeSuggestUserModel
                                                    ?.data?[index].chatExist ??
                                                false) {
                                              callNextScreenThen(context,
                                                  AppRoute.challengeChat,
                                                  (then) {
                                                pop(context);
                                              }, argument: {
                                                'challengeJoinedUser':
                                                    ChallengeJoinedUser(
                                                        sId:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .chatId ??
                                                                '',
                                                        oppositeUserName:
                                                            challengeSuggestUserModel
                                                                    ?.data?[
                                                                        index]
                                                                    .username ??
                                                                '',
                                                        groupMembers: [])
                                              });
                                            } else {
                                              sendMessage(
                                                  context,
                                                  state,
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .profilePhoto ??
                                                      ImagePathConstant
                                                          .networkImage2,
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .username ??
                                                      '',
                                                  challengeSuggestUserModel
                                                          ?.data?[index]
                                                          .skillScore ??
                                                      '--',
                                                  challengeSuggestUserModel
                                                          ?.data?[index].sId ??
                                                      '');
                                            }
                                          },
                                          userName: challengeSuggestUserModel
                                                  ?.data?[index].username ??
                                              '',
                                          isGroupChat: false,
                                          selectMember: (String memberId) {},
                                          userData: challengeSuggestUserModel
                                                  ?.data?[index] ??
                                              UserData(),
                                          checkBoxValue: false,
                                          selectedMemberLength:
                                              selectedMemberIds.length,
                                        );
                                      },
                                    )
                                  : noDataFound(LocalizationService().getString(
                                      'noResultFound',
                                      StringConstant.noResultFound)),
                        ),
                  if (widget.from == '2')
                    CustomButton(
                        title: (widget.chatId == null)
                            ? LocalizationService()
                                .getString('continueButton',
                                    StringConstant.continueButton)
                                .toUpperCase()
                            : LocalizationService()
                                .getString(
                                    'addToGroup', StringConstant.addToGroup)
                                .toUpperCase(),
                        onPress: () {
                          if (grpMember.isNotEmpty) {
                            if (widget.chatId == null) {
                              callNextScreen(
                                  context, AppRoute.challengeCreateGroup,
                                  argument: {
                                    "selectMemberIds": selectedMemberIds,
                                    "selectMembers": grpMember
                                  });
                            } else if (widget.chatId != null) {
                              Map<String, dynamic> formData = {
                                'userIds': selectedMemberIds
                              };
                              context
                                  .read<ChallengeChatCubit>()
                                  .addMemberInGroup(
                                      formData, widget.chatId ?? '');
                            }
                          } else {
                            showTopSnackBar(
                                context, 'Select at Least 1 Member', warnToast);
                          }
                        },
                        bgColor: grpMember.isNotEmpty ? green : lightGrey,
                        borderRadius: 3,
                        margin: const EdgeInsets.only(
                            left: 16, right: 16, bottom: 10),
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        textStyle: TextThemeFile.white16BoldPoppins(context))
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget noDataFound(String title) {
    return SafeArea(
      child: Container(
          alignment: Alignment.center,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                ImagePathConstant.noResultFound,
                fit: BoxFit.contain,
              ),
              sb(15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextThemeFile.black14BoldPoppins(context),
              ),
              //sb(16)
            ],
          )),
    );
  }

  sendMessage(
      BuildContext context,
      ChallengeChatState state,
      String profileImage,
      String userName,
      String skillScore,
      String oppositeUserId) {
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
                if (state is! ChallengeChatLoadingState) {
                  context
                      .read<ChallengeChatCubit>()
                      .sendChallengeRequest(oppositeUserId, 'send');
                }
              },
              cancelTap: () {
                pop(context);
              });
        });
  }
}
