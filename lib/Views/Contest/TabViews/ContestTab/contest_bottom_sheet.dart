import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class ContestBottomSheet extends StatelessWidget {
  final List<ContestTypeArray> contestTypeArray;
  final Function(int index) onContestTypeTap;
  final UpcomingMatchData upcomingMatchData;
  final VoidCallback createContestTap;
  final VoidCallback joinContestTap;

  const ContestBottomSheet(
      {super.key,
      required this.contestTypeArray,
      required this.upcomingMatchData,
        required this.onContestTypeTap,
        required this.createContestTap,
        required this.joinContestTap});

  @override
  Widget build(BuildContext context) {
    //print(contestTypeArray.length);
    return Container(
      height: contestTypeArray.isNotEmpty?350:null,
      margin: const EdgeInsets.fromLTRB(40, 40, 40, 20),
      padding:const EdgeInsets.only(bottom: 16,top: 16),
      width: deviceWidth(context),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), color: white),
      child: SingleChildScrollView(

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(18, 12, 21, 10),
              child: InkWell(
                onTap: () {

                  createContestTap();
                  // pop(context);
                  // callNextScreenThen(context, AppRoute.createContestViewPage,(then){
                  // },argument: {'upcomingMatchData':upcomingMatchData,'from':1});
                },
                child: Row(
                  children: [
                    const Icon(Icons.add_circle_outline),
                    sbw(5),
                     Text(LocalizationService().getString('createContest',StringConstant.createContest),
                      style: TextThemeFile.black12Poppins(context),
                    ),
                    const Expanded(
                        child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 17,
                      ),
                    ))
                  ],
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(18, 15, 21, 16),
              child: InkWell(
                onTap: () {
                  pop(context);
                  joinContestTap();
                },
                child: Row(
                  children: [
                    const Icon(Icons.confirmation_number_outlined),
                    sbw(5),
                     Text(LocalizationService().getString('enterContestCode',StringConstant.enterContestCode),

                      style:TextThemeFile.black12Poppins(context),
                    ),
                    const Expanded(
                        child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 17,
                      ),
                    ))
                  ],
                ),
              ),
            ),

            if(contestTypeArray.isNotEmpty)...[
              sb(10),
              Row(
                children: [
                  Expanded(child: divider()),
                  Container(
                    margin: const EdgeInsets.only(left: 5, right: 5),
                    child: Center(
                      child: Text(LocalizationService().getString('contestCategory', StringConstant.contestCategory,),

                        style: TextThemeFile.black12SemiBoldPoppins(context),
                      ),
                    ),
                  ),
                  Expanded(child: divider()),
                ],
              ),
            ],
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount:contestTypeArray.length,
                itemBuilder: (context,index){
                bool isLight=false;
                if(index %2 == 0){
                  isLight=true;
                }
              return Column(
                children: [
                  InkWell(
                    onTap:(){
                      onContestTypeTap(index);
                    },
                    child: Container(
                      //margin:const EdgeInsets.only(top: 25),
                      decoration:   BoxDecoration(color:isLight? white:fieldBoxBg),
                      padding: const EdgeInsets.fromLTRB(18, 12, 21, 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              /*if((contestTypeArray[index].image??'') != '')...[
                                CachedNetworkImage(
                                  //placeholder: (context,url)=> showProgressBar(),
                                  errorWidget: (context,err,url) => Image.asset(ImagePathConstant.appIconColor,height: 24,width: 24,fit: BoxFit.cover,),
                                  imageUrl: contestTypeArray[index].image??'',height: 24,width: 24,fit: BoxFit.cover,)
                                ,sbw(8),
                              ],*/
                              Text(
                                contestTypeArray[index].contestType??"",
                                style:TextThemeFile.black12Poppins(context),
                              ),
                            ],
                          ),
                          Text(
                            contestTypeArray[index].count.toString(),
                            style:TextThemeFile.black12Poppins(context),
                          )
                        ],
                      ),
                    ),
                  ),
                  divider(),
                ],
              );
            }),
            /*Container(
              margin: const EdgeInsets.only(top: 25),
              decoration: const BoxDecoration(color: fieldBoxBg),
              padding: const EdgeInsets.fromLTRB(18, 12, 21, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    StringConstant.megaContest,
                    style:TextThemeFile.black12Poppins(context),
                  ),
                  Text(
                    megaContestCount,
                    style: TextThemeFile.black12Poppins(context),
                  )
                ],
              ),
            ),
            divider(),
            Container(
              //margin:const EdgeInsets.only(top: 25),
              decoration: const BoxDecoration(color: white),
              padding: const EdgeInsets.fromLTRB(18, 12, 21, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    StringConstant.trendingNow,
                    style:TextThemeFile.black12Poppins(context),
                  ),
                  Text(
                    trendingNowCount,
                    style:TextThemeFile.black12Poppins(context),
                  )
                ],
              ),
            ),
            divider(),
            Container(
              decoration: const BoxDecoration(color: fieldBoxBg),
              padding: const EdgeInsets.fromLTRB(18, 12, 21, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    StringConstant.multipliersContests,
                    style:TextThemeFile.black12Poppins(context),
                  ),
                  Text(
                    multiplayerContestCount,
                    style: TextThemeFile.black12Poppins(context),
                  )
                ],
              ),
            ),
            divider(),
            Container(
              decoration: BoxDecoration(
                  color: white, borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.fromLTRB(18, 12, 21, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    StringConstant.winnings2x,
                    style: TextThemeFile.black12Poppins(context),
                  ),
                  Text(
                    winning2xCount,
                    style: TextThemeFile.black12Poppins(context),
                  )
                ],
              ),
            ),*/
            /*Container(
        decoration: BoxDecoration(
            color: white, borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.fromLTRB(18, 2, 21, 2),
        */
            /*child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              StringConstant.winnings2x,
              style: TextThemeFile.black12Poppins(context),
            ),
            Text(
              winning2xCount,
              style: TextThemeFile.black12Poppins(context),
            )
          ],
        ),*/
            /*)*/
          ],
        ),
      ),
    );
  }
}
