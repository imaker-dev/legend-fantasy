import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/support_qa_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

//ignore: must_be_immutable
class HelpSupportView extends StatelessWidget {
  HelpSupportView({super.key});

  final DrawerRepo drawerRepo = DrawerRepo();
  SupportQAModel? supportQAModel;
  bool isYesSelected = false;
  bool isNoSelected = false;
  List<bool> isYesSelectedList = [];
  List<bool> isNoSelectedList = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: Scaffold(
        backgroundColor: inviteBackground,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
              title: LocalizationService()
                  .getString('helpSupport', StringConstant.helpSupport)),
        ),
        body: BlocListener<DrawerCubit, DrawerState>(
          listener: (context, state) {
            if (state is DrawerAPI) {
              //api calling   faqSupportApi
              context.read<DrawerCubit>().faqSupportApi();
            }
          },
          child: BlocBuilder<DrawerCubit, DrawerState>(
            builder: (context, state) {
              if (state is DrawerInitial) {
                DeveloperModeChecker.checkAndShowDialog(context);
                DeveloperModeChecker.closeDialog(context);
                //first time initial state api to get WinnerApiState
                context.read<DrawerCubit>().api();
              }
              if (state is DrawerLoading) {
                return showProgressBar();
              }
              if (state is SupportChat) {
                //get data from api
                supportQAModel = state.data;
                isYesSelectedList =
                    List<bool>.filled(supportQAModel?.data?.length ?? 0, false);
                isNoSelectedList =
                    List<bool>.filled(supportQAModel?.data?.length ?? 0, false);
              }
              return LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Container(
                        margin: const EdgeInsets.only(
                            left: 16, right: 16, top: 16, bottom: 16),
                        child: Column(
                          children: [
                            // Container(
                            //   decoration: BoxDecoration(
                            //       borderRadius: const BorderRadius.only(
                            //           bottomRight: Radius.circular(8),
                            //           bottomLeft: Radius.circular(8)),
                            //       border: Border(bottom: BorderSide(color: arrowBackground, width: 1))),
                            //   child: CustomListTile(
                            //     height: deviceHeight(context) * 0.07,
                            //     radius: BorderRadius.circular(12),
                            //     title: LocalizationService().getString('browseAllTopics', StringConstant.browseAllTopics),
                            //     trailingIconPath: ImagePathConstant.rightArrow,
                            //     leadingIconPath: ImagePathConstant.browseIcon,
                            //     leadingIconWidth: getWidth(30, context),
                            //     leadingIconHeight: getHeight(30, context),
                            //   ),
                            // ),
                            // sb(8),
                            CustomListTile(
                              height: deviceHeight(context) * 0.07,
                              radius: BorderRadius.circular(12),
                              title: LocalizationService().getString(
                                  'viewPastTickets',
                                  StringConstant.viewPastTickets),
                              trailingIconPath: ImagePathConstant.rightArrow,
                              leadingIconPath: ImagePathConstant.browseIcon,
                              leadingIconWidth: getWidth(30, context),
                              leadingIconHeight: getHeight(30, context),
                              onTap: () {
                                callNextScreen(
                                    context, AppRoute.pastTicketViewPage);
                              },
                            ),
                            Container(
                              alignment: Alignment.centerLeft,
                              margin:
                                  const EdgeInsets.only(top: 10, bottom: 16),
                              child: Text(
                                LocalizationService().getString(
                                    'mostAskedQuestions',
                                    StringConstant.mostAskedQuestions),
                                style: TextThemeFile.black16SemiBold(context),
                              ),
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: supportQAModel?.data?.length ?? 0,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    CustomListTile(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.07,
                                      radius: const BorderRadius.only(
                                          topRight: Radius.circular(8),
                                          topLeft: Radius.circular(8)),
                                      title: supportQAModel
                                              ?.data?[index].question ??
                                          "",
                                      titleTextStyle:
                                          TextThemeFile.black12Poppins(context),
                                      trailingIconPath:
                                          ImagePathConstant.rightArrow,
                                      onTap: () {
                                        showModalBottomSheet(
                                            constraints: const BoxConstraints(
                                                maxWidth: double.infinity),
                                            backgroundColor: transparent,
                                            context: context,
                                            builder: (context) {
                                              return commonBottomModelSheet(
                                                  supportQAModel?.data?[index]
                                                          .question ??
                                                      "",
                                                  supportQAModel?.data?[index]
                                                          .anwser ??
                                                      "",
                                                  index);
                                            });
                                      },
                                    ),
                                    divider(),
                                  ],
                                );
                              },
                            ),
                            const Spacer(),
                            Container(
                              margin: const EdgeInsets.only(top: 20),
                              child: Text(
                                LocalizationService().getString(
                                    'findWhatYouWere',
                                    StringConstant.findWhatYouWere),
                                style:
                                    TextThemeFile.activeText12Poppins(context),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                callNextScreen(context, AppRoute.generateQuery);
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.only(top: 8, bottom: 12),
                                padding:
                                    const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                width: deviceWidth(context) * 0.5,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(68),
                                  border: Border.all(color: blackBg, width: 1),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                        ImagePathConstant.editIcon),
                                    sbw(3),
                                    Text(
                                      LocalizationService().getString(
                                          'generateQuery',
                                          StringConstant.generateQuery
                                              .toUpperCase()),
                                      style: TextThemeFile.black12Bold(context),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ),
    );
  }

  //bottom sheet support detail
  commonBottomModelSheet(String title, String desc, index) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return Container(
        width: deviceWidth(context),
        color: white,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      pop(context);
                    },
                    child: Container(
                        alignment: Alignment.center,
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                            color: fieldBoxBg,
                            borderRadius: BorderRadius.circular(30)),
                        child: const Icon(
                          Icons.clear,
                          color: blackBg,
                        )),
                  ),
                  Expanded(child: Container())
                ],
              ),
            ),
            divider(),
            Container(
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Text(
                title,
                style: TextThemeFile.black16SemiBold(context),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child:
                  Text(desc, style: TextThemeFile.activeText12Poppins(context)),
            ),
            Container(
              padding: const EdgeInsets.all(
                16,
              ),
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                  color: arrowBackground,
                  blurRadius: 5.0,
                  offset: const Offset(0, -5),
                ),
                const BoxShadow(
                  color: white,
                  offset: Offset(0, 0),
                ),
                const BoxShadow(
                  color: white,
                  offset: Offset(-0, 0),
                ),
              ], color: white),
              child: isYesSelectedList[index] == true
                  ? Container(
                      padding: const EdgeInsets.all(8),
                      width: deviceWidth(context) * .9,
                      color: myMatchCardBottomBg2.withOpacity(.3),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            color: darkGreen,
                          ),
                          sbw(10),
                          Text(
                            LocalizationService().getString(
                                'greatThanks', StringConstant.greatThanks),
                            style: TextThemeFile.darkGreen12SemiBoldPoppins(
                                context),
                          ),
                        ],
                      ),
                    )
                  : isNoSelectedList[index] == true
                      ? Container(
                          padding: const EdgeInsets.all(8),
                          width: deviceWidth(context) * .9,
                          color: blue.withOpacity(.1),
                          child: Row(
                            children: [
                              SvgPicture.asset(ImagePathConstant.question),
                              sbw(10),
                              GestureDetector(
                                onTap: () {
                                  callNextScreen(
                                      context, AppRoute.generateQuery);
                                },
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                    text: LocalizationService().getString(
                                        'ohSorry', StringConstant.ohSorry),
                                    style:
                                        TextThemeFile.black12Poppins(context),
                                  ),
                                  TextSpan(
                                    text: LocalizationService().getString(
                                        'writeToUs', StringConstant.writeToUs),
                                    style:
                                        TextThemeFile.underlineBlack10(context),
                                  ),
                                ])),
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  LocalizationService().getString(
                                      'doseThisInfoHelpFull',
                                      StringConstant.doseThisInfoHelpFull),
                                  style: TextThemeFile.black12Poppins(context),
                                ),
                              ],
                            ),
                            sb(8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isYesSelectedList[index] = true;
                                      isNoSelectedList[index] = false;
                                    });
                                  },
                                  child: Container(
                                    padding:
                                        const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                    decoration: BoxDecoration(
                                        color: isYesSelectedList[index]
                                            ? green
                                            : white,
                                        border: Border.all(
                                            color: isYesSelectedList[index]
                                                ? green
                                                : blackBg,
                                            width: 1),
                                        borderRadius:
                                            BorderRadius.circular(68)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.thumb_up_alt_outlined,
                                          color: isYesSelectedList[index]
                                              ? white
                                              : blackBg,
                                          size: getIconSize(20, context),
                                        ),
                                        sbw(5),
                                        Text(
                                            LocalizationService().getString(
                                                'yes',
                                                StringConstant.yes
                                                    .toUpperCase()),
                                            style: isYesSelectedList[index]
                                                ? TextThemeFile
                                                    .white13BoldPoppins(context)
                                                : TextThemeFile.black12Bold(
                                                    context))
                                      ],
                                    ),
                                  ),
                                ),
                                sbw(24),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isYesSelectedList[index] = false;
                                      isNoSelectedList[index] = true;
                                    });
                                  },
                                  child: Container(
                                    padding:
                                        const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                    decoration: BoxDecoration(
                                        color: isNoSelectedList[index]
                                            ? mainColor2
                                            : white,
                                        border: Border.all(
                                            color: isNoSelectedList[index]
                                                ? mainColor2
                                                : blackBg,
                                            width: 1),
                                        borderRadius:
                                            BorderRadius.circular(68)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.thumb_down_alt_outlined,
                                          color: isNoSelectedList[index]
                                              ? white
                                              : blackBg,
                                          size: getIconSize(20, context),
                                        ),
                                        sbw(5),
                                        Text(
                                          LocalizationService().getString('no',
                                              StringConstant.no.toUpperCase()),
                                          style: isNoSelectedList[index]
                                              ? TextThemeFile
                                                  .white13BoldPoppins(context)
                                              : TextThemeFile.black12Bold(
                                                  context),
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
            )
          ],
        ),
      );
    });
  }
}
