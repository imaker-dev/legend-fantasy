import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomAuthWidget extends StatelessWidget {
  final String pageTitle;
  final String? pageSubTitle;
  final Widget widget;
  final String title;
  final String? subTitle;
  final Function()? onTap;

  const CustomAuthWidget({
    super.key,
    required this.pageTitle,
    this.pageSubTitle,
    required this.widget,
    required this.title,
    this.subTitle,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      appBar: AppBar(
        backgroundColor: mainColor,
        toolbarHeight: 80,
        systemOverlayStyle:  SystemUiOverlayStyle.light,
        titleSpacing: 0,
        title: Container(alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(pageTitle,
                style: TextThemeFile.white24Bold(context),
              ),
              pageSubTitle !=null?  Text(
                pageSubTitle ??"",
                textAlign: TextAlign.center,
                style: TextThemeFile.white12Poppins(context),
              ): Container()
            ],
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: GestureDetector(
            onTap: onTap ??() {
                  pop(context);
                },
            child:CircleAvatar(
              radius: 24,
              backgroundColor: transparent,
              child: SvgPicture.asset(
                ImagePathConstant.backArrow,
                colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                height: 28,width: 28,
              ),
            ),
          ),
        ),
        //for title align center
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: GestureDetector(
              child:CircleAvatar(
                radius: 24,
                backgroundColor: transparent,
                child: SvgPicture.asset(
                  ImagePathConstant.backArrow,
                  colorFilter: const ColorFilter.mode(transparent, BlendMode.srcIn),
                  height: 28,width: 28,
                ),
              ),
            ),
          )
        ],
        // flexibleSpace: Container(
        //   decoration: const BoxDecoration(
        //     color: mainColor
        //   ),
        // ),
      ),
      resizeToAvoidBottomInset: false,
      body: LayoutBuilder(builder: (BuildContext context,BoxConstraints constraints){
        return ConstrainedBox(
          constraints:  BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: IntrinsicHeight(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    //margin:const EdgeInsets.fromLTRB(0, 6, 0, 6) ,
                    padding: const EdgeInsets.fromLTRB(16, 32, 16, 6),
                    width: deviceWidth(context),
                    decoration: const BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                    ),
                    child: widget,
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}

