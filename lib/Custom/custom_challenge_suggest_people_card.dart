import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomChallengeSuggestPeopleCard extends StatelessWidget {
  final String profileImageUrl;
  final String skillScore;
  final String userName;
  final VoidCallback messageOnTap;
  final VoidCallback onTap;

  const CustomChallengeSuggestPeopleCard(
      {super.key,
      required this.profileImageUrl,
      required this.skillScore,
      required this.messageOnTap,
      required this.onTap, required this.userName});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding:const EdgeInsets.all(16),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
        ),
        child: Row(
          children: [
            Container(
              height: 40,width: 40,decoration:const  BoxDecoration(
              shape: BoxShape.circle,

            ),
              child: ClipOval(
                child: CachedNetworkImage(
                  fit: BoxFit.fill,
                  imageUrl: profileImageUrl,
                  errorWidget: (context,url,error) => Image.network(ImagePathConstant.networkImage2),
                ),
              ),
            ),
            sbw(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userName,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                    style: TextThemeFile.black14BoldPoppins(context),),
                  Text("${LocalizationService().getString('skillScore', StringConstant.skillScore)}: $skillScore",style: TextThemeFile.activeText14MediumPoppins(context),)
                ],
              ),
            ),
            InkWell(
              onTap: messageOnTap,
              child: Container(
                padding: const EdgeInsets.only(left: 8,right: 8,top: 3,bottom: 3),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: transparent.withOpacity(0.2),width: 1)
                ),
                child: Text(LocalizationService().getString('messageButton', StringConstant.message).toUpperCase(),style: TextThemeFile.black14BoldPoppins(context),),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CustomChallengePeopleCard extends StatelessWidget {
  final String profileImageUrl;
  final String skillScore;
  final String userName;
  final VoidCallback onTap;
  final bool isGroupChat;
  final UserData userData;
  final bool checkBoxValue;
  final int selectedMemberLength;
  final Function(String memberId) selectMember;

  const CustomChallengePeopleCard(
      {super.key,
        required this.profileImageUrl,
        required this.skillScore,
        required this.onTap,
        required this.userName,
        required this.isGroupChat,
        required this.selectMember,
        required this.userData, required this.checkBoxValue, required this.selectedMemberLength});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: isGroupChat?(){
            selectMember(userData.sId ?? '');
          }:onTap,
          child: Container(
            padding:const EdgeInsets.all(16),
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
            ),
            child: Row(
              children: [
                Container(
                  height: 40,width: 40,decoration:const  BoxDecoration(
                  shape: BoxShape.circle,
                ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      fit: BoxFit.fill,
                      imageUrl: profileImageUrl,
                      errorWidget: (context,url,error) => Image.network(ImagePathConstant.networkImage2),
                    ),
                  ),
                ),
                sbw(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                        style: TextThemeFile.black14BoldPoppins(context),),
                      Text("${LocalizationService().getString('skillScore',StringConstant.skillScore)}: $skillScore",style: TextThemeFile.activeText14MediumPoppins(context),)
                    ],
                  ),
                ),
                isGroupChat
                    ? Checkbox(
                    value: checkBoxValue,
                    activeColor: green,
                    onChanged: (onChanged) {
                      selectMember(userData.sId ?? '');
                    })
                    :Container()
              ],
            ),
          ),
        ),
        if((isGroupChat &&  (!checkBoxValue ) && (StringConstant.challengeGroupMemberSize==selectedMemberLength)) ||false)
        Positioned(
          top: 0,bottom: 0,right: 0,left: 0,
          child: Container(
            decoration: BoxDecoration(color: white.withOpacity(0.3)),
          ),
        )
      ],
    );
  }
}
