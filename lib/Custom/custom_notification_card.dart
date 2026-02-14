import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomNotificationCard extends StatelessWidget {
  final String title;
  final String description;
  final Color backgroundColor;
   final String imageUrl;
  final VoidCallback onTap;

  const CustomNotificationCard(
      {super.key,
      required this.title,
      required this.description,
      required this.backgroundColor,
       required this.imageUrl,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16,8,16,8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      alignment: Alignment.centerLeft,
                      margin: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                            style: TextThemeFile.black14SemiBoldPoppins(context),
                          ),
                          sb(5),
                          Text(
                            description, softWrap: true,
                            style: TextThemeFile.activeText12(context),
                            maxLines: 3, overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if(imageUrl != '')SizedBox(width:double.infinity,child: InkWell(onTap: onTap,child: CachedNetworkImage(imageUrl: imageUrl,fit: BoxFit.cover,height: 150,))),
          divider()
        ],
      ),
    );
  }
}
