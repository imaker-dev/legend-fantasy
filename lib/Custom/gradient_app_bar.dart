import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class GradientAppBar extends StatelessWidget {
  final String title;
  final List<Widget>? actions;
  final Function()? onTap;
  final Widget? titleWidget;
  final Widget? leadingIcon;
  final double? titleSpacing;
  final Color? statusBarColor;
  final double? toolbarHeight;
  const GradientAppBar(
      {super.key,
      required this.title,
      this.actions,
      this.onTap,
      this.titleWidget,
      this.leadingIcon,
      this.titleSpacing,
      this.statusBarColor, this.toolbarHeight,
      });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: SystemUiOverlayStyle.light,
      // systemOverlayStyle:  SystemUiOverlayStyle(
      //   statusBarBrightness: Brightness.light,
      //   statusBarIconBrightness:Brightness.light,
      //   statusBarColor: statusBarColor ?? transparent,
      // ),
      titleSpacing: titleSpacing,
      toolbarHeight: toolbarHeight,
      centerTitle: false,
      title: titleWidget ??
          Text(
            title.toUpperCase(),
            style: TextThemeFile.white18BoldKunnari(context),
          ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              end: Alignment.centerRight,
              colors: [dashboardGradient1, dashboardGradient2],
              stops: [0.2, 1.0]),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 15.0),
        child: GestureDetector(
          onTap: onTap ??
              () {
                pop(context);
              },
          child:leadingIcon?? CircleAvatar(
            radius: 24,
            backgroundColor: transparent/*white.withOpacity(.25)*/,
            child: SvgPicture.asset(
              ImagePathConstant.backArrow,
              colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
              height: 28,width: 28,
            ),
          ),
        ),
      ),
      actions: actions,
    );
  }
}
