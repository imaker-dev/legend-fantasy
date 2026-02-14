import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/ticket_create_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

//ignore: must_be_immutable
class GenerateQuery extends StatelessWidget {
  GenerateQuery({super.key});

  final DrawerRepo drawerRepo = DrawerRepo();
  final msgController = TextEditingController();
  TicketCreateModel ticketCreateModel = TicketCreateModel();
  List<String> queryList = [
    LocalizationService().getString('general', StringConstant.general),
    LocalizationService().getString('sales', StringConstant.sales),
    LocalizationService().getString('technical', StringConstant.technical),
    LocalizationService().getString('deposits', StringConstant.deposits),
    LocalizationService().getString('withdrawals', StringConstant.withdrawals)
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocListener<DrawerCubit, DrawerState>(
        listener: (context, state) {
          if (state is SupportLoaded) {
            //query or ticket generate success
            ticketCreateModel = state.data;
            // showTopSnackBar(context,ticketCreateModel.message.toString(), sucessToast);
            //
            // callNextScreenWithEnd(context, AppRoute.supportChatScreenPage, argument: {
            //   'ticketId':  ticketCreateModel.data?.first.ticketId },);
          }
        },
        child: BlocBuilder<DrawerCubit, DrawerState>(
          builder: (context, state) {
            int selectedIndex = -1;
            //query selection state update
            if (state is SupportQueryState) {
              selectedIndex = state.selectedIndex;
            }
            if (state is DrawerLoading) {
              //loading state- to show loader
              showProgressBar();
            }
            if (state is DrawerError) {
              //throws error message
              showTopSnackBar(context, state.error, errorToast);
            }
            return Scaffold(
              backgroundColor: inviteBackground,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                elevation: 0,
                centerTitle: true,
                backgroundColor: white,
                leading: GestureDetector(
                  onTap: () {
                    pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SvgPicture.asset(ImagePathConstant.backArrow),
                  ),
                ),
                title: Text(
                    LocalizationService()
                        .getString('supportTeam', StringConstant.supportTeam),
                    style: TextThemeFile.black18Bold(context)),
              ),
              body: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        LocalizationService().getString(
                            'selectQueryType', StringConstant.selectQueryType),
                        softWrap: true,
                        overflow: TextOverflow.visible,
                        style:
                            TextThemeFile.activeText14MediumPoppins(context)),
                    sb(10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: queryList.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            sb(10),
                            CustomListTile(
                              height: deviceHeight(context) * 0.07,
                              radius: BorderRadius.circular(12),
                              borderColor:
                                  selectedIndex == index ? black : white,
                              title: queryList[index],
                              leadingIconPath: ImagePathConstant.info,
                              leadingIconWidth: getWidth(30, context),
                              leadingIconHeight: getHeight(30, context),
                              widget: selectedIndex == index
                                  ? SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: SvgPicture.asset(
                                          ImagePathConstant.paymentRequest))
                                  : Container(),
                              titleTextStyle:
                                  TextThemeFile.black14SemiBoldPoppinsFixed(
                                      context),
                              onTap: () {
                                context
                                    .read<DrawerCubit>()
                                    .isQuerySelected(index);
                              },
                            ),
                          ],
                        );
                      },
                    ),
                    const Spacer(),
                    CustomButton(
                        title: LocalizationService().getString(
                            'continueButton', StringConstant.continueButton),
                        onPress: () {
                          if (selectedIndex != -1) {
                            //send query api calling
                            callNextScreenWithEnd(
                              context,
                              AppRoute.supportChatScreenPage,
                              argument: {
                                'queryType': context
                                    .read<DrawerCubit>()
                                    .getQueryType(selectedIndex),
                                'from': 'ticketGenerate'
                              },
                            );
                            // context.read<DrawerCubit>().createTicketSupport(
                            //     context.read<DrawerCubit>().getQueryType(selectedIndex));
                          } else if (selectedIndex == -1) {
                            showTopSnackBar(
                                context,
                                LocalizationService().getString(
                                    'selectQueryType',
                                    StringConstant.selectQueryType),
                                errorToast);
                          }
                        },
                        bgColor: mainColor,
                        borderRadius: 12,
                        padding: const EdgeInsets.all(16),
                        textStyle: TextThemeFile.white12BoldPoppins(context))
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
