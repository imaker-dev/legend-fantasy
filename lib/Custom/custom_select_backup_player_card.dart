import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomSelectBackupPlayerCard extends StatelessWidget {
  final String backupPlayerCount;
  final VoidCallback removePlayer;
  final String playerName;
  final String imageUrl;
  final String teamName;
  final String role;

  const CustomSelectBackupPlayerCard(
      {super.key,
      required this.backupPlayerCount,
      required this.removePlayer,
      required this.playerName,
        required this.imageUrl, required this.teamName, required this.role});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          Container(
            padding:const EdgeInsets.only(right: 6,left: 5,top: 6),
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient:const LinearGradient(
                      begin: Alignment.topLeft,end: Alignment.bottomRight,
                      colors: [selectPlayerShadow1,selectPlayerShadow2]
                  )
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      alignment: Alignment.bottomCenter,
                      child: CachedNetworkImage(
                          imageUrl: imageUrl == ''
                              ? ImagePathConstant.networkImage2
                              : imageUrl,height: 45,width: 45,
                          placeholder: (context,url) => Image.network(ImagePathConstant.networkImage2),
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                    ),
                  ),
                  Container(
                    width: deviceWidth(context),
                    padding:const EdgeInsets.only(bottom: 3),
                    decoration:const   BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(7),
                            topLeft: Radius.circular(7),
                            bottomRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10))
                    ),child: Column(
                    children: [
                      sb(5),
                      Text(playerName.length>6?"${playerName.substring(0,6)}..":playerName,style: TextThemeFile.black10SemiBoldPoppins(context),),
                      Container(
                        padding:const EdgeInsets.only(left: 4,right: 4,top: 4,bottom: 4),
                        decoration: BoxDecoration(
                            color: transparent.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(3)
                        ),
                        child: RichText(text: TextSpan(
                          children: [
                            TextSpan(
                              text: teamName,
                              style: TextThemeFile.white8w600Poppins(context)
                            ),
                            TextSpan(
                              text: ' - $role',
                              style: TextThemeFile.white8Poppins(context)
                            )
                          ]
                        )),
                      )
                    ],
                  ),)
                ],
              ),
            ),
          ),
          Positioned(right: 0,
              child: InkWell(
                onTap: removePlayer,
                child: Container(
                    decoration:const BoxDecoration(
                        color:lightred,
                        shape: BoxShape.circle
                    ),
                    child:const Icon(Icons.remove,color:white,size: 24,)),
              )),
          Positioned(child: Container(
            margin:const EdgeInsets.fromLTRB(9, 9, 0, 0),
            child: Text('B$backupPlayerCount',style: TextThemeFile.backUpBoxTitle24BoldKunnari(context),),
          ))
        ],
      ),
    );
  }
}

class CustomUnSelectBackupPlayerCard extends StatelessWidget {
  final String backupPlayerCount;
  const CustomUnSelectBackupPlayerCard({super.key, required this.backupPlayerCount});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:const EdgeInsets.only(right: 5,left: 6,top: 6),
        child: Container(

          alignment: Alignment.center,
          decoration: BoxDecoration(
              color:borderColor,
              borderRadius: BorderRadius.circular(10)
          ),
          child: Text('B$backupPlayerCount',style: TextThemeFile.dividerGradient24BoldKunnari(context),),
        ),
      ),
    );
  }
}

