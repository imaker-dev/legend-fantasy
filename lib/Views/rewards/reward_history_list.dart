import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/reward_coin_history_model.dart';
import 'package:fantasy_app/all_repo/reward_repo.dart';
import 'package:fantasy_app/bloc_files/reward/reward_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class RewardHistoryList extends StatelessWidget {
  RewardHistoryList({super.key});
  final RewardRepo rewardRepo=RewardRepo();
  RewardCoinHistoryModel? rewardCoinHistoryModel;
   var scrollController = ScrollController();
   int page=1;
   bool callApi=true;
  String formatDate(String isoDateString) {
    if (isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }
    try {
      DateTime parsedDate = DateTime.parse(isoDateString);
      DateFormat formatter = DateFormat('dd MMM yyyy');
      return formatter.format(parsedDate);
    } catch (e) {
      return ''; // Handle parsing errors
    }
  }
  //bool value is on scroll if data is not present api does not have to call
   bool dataFetched = false;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RewardCubit(rewardRepo),
      child: BlocListener<RewardCubit, RewardState>(
        listener: (context, state) {
          if (state is RewardApiCallingState && !dataFetched) {
            if(page==1){
              context.read<RewardCubit>().rewardHistory(page, StringConstant.pageSize);
            }
            dataFetched = true;
          }

          if(state is RewardErrorState){
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<RewardCubit, RewardState>(
          builder: (context, state) {
            //first time initial state api to get RewardApiCallingState
            if(state is RewardInitial && !dataFetched){
              context.read<RewardCubit>().api();
            }
            if(state is RewardSuccess){
              if (rewardCoinHistoryModel == null) {
                //initialize the api data to model
                rewardCoinHistoryModel = state.rewardData;
              } else {
                if(state.rewardData.data.length>0)  {
                  rewardCoinHistoryModel?.data?.addAll(state.rewardData.data ?? []);
                  callApi=true;
                } else{
                  callApi=false;
                }
              }
              // on scroll after limit api will call
              scrollController.addListener(() {
                if (scrollController.position.pixels ==
                    scrollController.position.maxScrollExtent) {
                  if (callApi) {
                    callApi = false;
                    page++;
                    context.read<RewardCubit>().rewardHistoryMore(page, StringConstant.pageSize);
                  }
                }
              });
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(
                  title: LocalizationService().getString('rewardHistory', StringConstant.rewardHistory.toUpperCase()),
                  actions: [
                    Container(
                      padding: const EdgeInsets.only(right: 10),
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        color: white.withOpacity(.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(ImagePathConstant.goldStar),
                          sbw(8),
                          Text(
                            totalLegendCoins.toString(),
                            style: TextThemeFile.white16BoldPoppins(context),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              body: (state is RewardLoadingState)?showProgressBar(): rewardCoinHistoryModel?.data?.length==0? Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SvgPicture.asset(
                        ImagePathConstant.noResultFound,
                        fit: BoxFit.contain,
                      ),
                    ),
                    sb(35),
                    Text( LocalizationService().getString('noRewardHistory',StringConstant.noRewardHistory),
                      textAlign: TextAlign.center,
                      style: TextThemeFile.black14BoldPoppins(context),
                    ),
                    sb(16)
                  ],
                ),
              ):  Column(
                children: [
                  if(betaVersion != '')...[
                    Container(
                      color: lightRed.withOpacity(.6),
                      margin: const EdgeInsets.only(top: 10,bottom: 20),
                      padding: const EdgeInsets.all(16.0),
                      child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                    ),
                  ],
                    Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      physics: const ScrollPhysics(),
                      itemCount: rewardCoinHistoryModel?.data?.length,
                      itemBuilder: (context, index) {
                        final reward =  rewardCoinHistoryModel?.data?[index];
                        String formattedDate = formatDate(reward?.createdAt ??"" );
                        //to get different date for showing list date wise
                        bool isDifferentDate = index == 0 || formatDate(rewardCoinHistoryModel?.data?[index - 1].createdAt ??"") != formattedDate;
                        return Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isDifferentDate)
                              Padding(padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16.0),
                                child: Text(formattedDate,
                                  style: TextThemeFile.activeText12Poppins(context),
                                ),
                              ),
                            divider(),
                            ListTile(tileColor: white,
                              leading: CircleAvatar(
                                  backgroundColor:reward?.isDeduct==true?lightRed.withOpacity(.4): archiveBack,
                                  child: SvgPicture.asset(colorFilter:  ColorFilter.mode(reward?.isDeduct==true?mainColor2.withOpacity(.4): green, BlendMode.srcIn),
                                    ImagePathConstant.archive,
                                  )),
                              title: Text(reward?.teamVSName ??"",
                                  style: TextThemeFile.black16SemiBold(context)),
                              subtitle: Text(reward?.isDeduct==true?formattedDate:"${LocalizationService().getString('youEarnedCoined', StringConstant.youEarnedCoined)} $formattedDate",
                                  style: TextThemeFile.activeText10Poppins(context)),
                              trailing: SizedBox(width: 100,
                                child: Row(mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(reward?.isDeduct==true?"- ${reward?.legendCoins.toString()??""}":"+ ${reward?.legendCoins.toString() ??""}",
                                        style: TextThemeFile.black16SemiBold(context)),
                                    sbw(5),
                                    SvgPicture.asset(
                                      ImagePathConstant.goldStar,
                                      height: 16, width: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
