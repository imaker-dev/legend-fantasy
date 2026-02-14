import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'height_box.dart';

class CustomTeamCardRight extends StatelessWidget {
  final String teamImageUrl;
  final String teamName;
  const CustomTeamCardRight(
      {super.key, required this.teamImageUrl, required this.teamName});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            softWrap: true,
            overflow: TextOverflow.ellipsis,
            teamName,
            style: TextThemeFile.teamNameBlack12SemiBoldPoppins(context),
          ),
          sbw(12),
          Container( height: 40,
              width: 40,
              decoration: BoxDecoration(shape: BoxShape.circle,border: Border.all(color: arrowBackground,width: 1)),
              child: ClipOval(
                child: CachedNetworkImage(
                    imageUrl: teamImageUrl == ''
                        ? ImagePathConstant.teamDummyImage
                        : teamImageUrl,
                    fit: BoxFit.fill,
                    height: 40,width: 40,
                    errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)),
              )
          ),
        ],
      ),
    );
  }
}
