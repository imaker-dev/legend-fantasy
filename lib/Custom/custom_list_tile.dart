import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomListTile extends StatelessWidget {
  final String? leadingIconPath;
  final String title;
  final String? subTitle;
  final String? trailingIconPath;
  final Function()? onTap;
  final BorderRadius? radius;
  final double? height;
  final Widget? widget;
  final double? leadingIconHeight;
  final double? leadingIconWidth;
  final TextStyle? titleTextStyle;
  final TextStyle? subTitleTextStyle;
  final Color? color;
  final Color? borderColor;


  const CustomListTile({
    super.key,
    this.leadingIconPath,
    required this.title,
    this.trailingIconPath,
    this.onTap,
    this.radius,
    this.subTitle,
    this.height,
    this.widget, this.leadingIconHeight,
    this.leadingIconWidth,
    this.titleTextStyle,
    this.subTitleTextStyle,
    this.color,
    this.borderColor
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration:BoxDecoration(color:color ?? white,
        borderRadius: radius,
        border:Border.all(color: borderColor??white,width: 1)
      ),
      padding: const EdgeInsets.all(7.0),
      child: InkWell(
        onTap:onTap,
        child: Row(
          children: [
            sbw(5),
            if (leadingIconPath != null)
            SizedBox(
              height: leadingIconHeight ?? 30,
              width:leadingIconWidth ?? 30,
              child: SvgPicture.asset(
                leadingIconPath!,
                colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),
              ),
            ),
            if (leadingIconPath != null)
            sbw(10),
            Expanded( flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style:titleTextStyle ?? TextThemeFile.black14SemiBoldPoppins(context)
                  ),
                  if (subTitle != null)
                  Text(
                    subTitle!,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style:subTitleTextStyle ?? TextThemeFile.activeText11Poppins(context)
                  ),
                ],
              ),
            ),
            const Spacer(),
            if(widget !=null)
              widget!,
            if (trailingIconPath != null)
              SizedBox(
                height: 20,
                width: 20,
                child: SvgPicture.asset(trailingIconPath!),
              ),
            sbw(7),
          ],
        ),
      ),
    );
  }
}
