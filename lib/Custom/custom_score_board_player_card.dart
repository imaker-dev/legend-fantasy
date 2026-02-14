import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/score_card_model.dart';

class CustomScoreBoardPlayerCard extends StatelessWidget {
  final BatsmenData batsmenData;
  final bool selectedInMyTeam;
  final bool isCaptainIconShow;
  final String iconLatter;

  const CustomScoreBoardPlayerCard(
      {super.key,
      required this.batsmenData,
      required this.selectedInMyTeam,
      required this.isCaptainIconShow,
        required this.iconLatter });

  @override
  Widget build(BuildContext context) {
    String desc=batsmenData.outDesc.toString();
    String batName=batsmenData.batName??'';
    return Container(
      padding:const EdgeInsets.fromLTRB(5, 8, 13, 8),
      decoration: BoxDecoration(
          color:selectedInMyTeam?scoreBoardPlayerCardBg.withOpacity(0.2):white,
          border:const Border(
              bottom: BorderSide(color: devinderColor,width: 1)
          )
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Image.network(batsmenData.image!=""?batsmenData.image??ImagePathConstant.networkImage2:ImagePathConstant.networkImage2,height: 35,width: 35,),
                  ),
                  if(isCaptainIconShow)Positioned(child: Container(
                    height: 18,
                    width: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: black,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: white, width: 0.67)),
                    child: Text(
                      iconLatter, style: TextThemeFile.white8w600Poppins(context),
                    ),
                  ),)
                ],
              ),
              sbw(7),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(batName,style: TextThemeFile.black10PoppinsRegular(context),maxLines: 1, overflow: TextOverflow.ellipsis,softWrap:true),
                    Text(desc,maxLines: 1, overflow: TextOverflow.ellipsis,softWrap:true,style: TextThemeFile.activeText11NormalPoppins(context),),
                  ],
                ),
              )
            ],
          )),
          Expanded(child: Row(
            children: [
              Expanded(child: Text(batsmenData.runs.toString(),textAlign: TextAlign.right,style: TextThemeFile.black12Medium(context),)),
              sbw(8),
              Expanded(child: Text(batsmenData.balls.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(batsmenData.fours.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(batsmenData.sixes.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(batsmenData.strikeRate.toString(),textAlign: TextAlign.right,maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText12MediumPoppins(context),)),
            ],
          ))
        ],
      ),
    );
  }
}

class CustomScoreBoardBowlerCard extends StatelessWidget {
  final BowlersData bowlersData;
  const CustomScoreBoardBowlerCard({super.key, required this.bowlersData});

  @override
  Widget build(BuildContext context) {
    String bowlName=bowlersData.bowlName??'';
    return Container(
      padding:const EdgeInsets.fromLTRB(13, 8, 13, 8),
      decoration:const BoxDecoration(
          color:white,
          border: Border(
              bottom: BorderSide(color: devinderColor,width: 1)
          )
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Row(
            children: [
              Image.network(bowlersData.image!=""?bowlersData.image??ImagePathConstant.networkImage2:ImagePathConstant.networkImage2,height: 35,width: 35,),
              sbw(7),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bowlName.length>20?"${bowlName.substring(0,20)}...":bowlName,style: TextThemeFile.black10PoppinsRegular(context),),
                ],
              )
            ],
          )),
          Expanded(child: Row(
            children: [
              Expanded(child: Text(bowlersData.overs.toString(),textAlign: TextAlign.right,style: TextThemeFile.black12Medium(context),)),
              sbw(8),
              Expanded(child: Text(bowlersData.maidens.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(bowlersData.runs.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(bowlersData.wickets.toString(),textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
              sbw(8),
              Expanded(child: Text(bowlersData.economy.toString(),textAlign: TextAlign.right,maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText12MediumPoppins(context),)),
            ],
          ))
        ],
      ),
    );
  }
}


class CustomScoreBordWicket extends StatelessWidget {
  final WicketsData wicketsData;
  const CustomScoreBordWicket({super.key, required this.wicketsData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:const EdgeInsets.fromLTRB(16, 10, 16, 5),
      decoration: const BoxDecoration(color:white,),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              flex: 2,
              child: Row(
                children: [
                  Text(wicketsData.batName??'',style: TextThemeFile.black12NormalPoppins(context),)
                ],
              )),
          Expanded(
              child: Row(
                children: [
                  Expanded(child: Text('${wicketsData.wktRuns}/${wicketsData.wktNbr}',textAlign: TextAlign.right,style: TextThemeFile.black12NormalPoppins(context),)),
                  sbw(35),
                  Expanded(child: Text(wicketsData.wktOver.toString(),textAlign: TextAlign.right,style: TextThemeFile.black12NormalPoppins(context),)),
                ], 
              ))
        ],
      ),
    );
  }
}

