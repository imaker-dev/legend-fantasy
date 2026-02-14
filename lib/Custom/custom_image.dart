import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class CustomImage extends StatelessWidget {
 final String image;
 final double radius;
 final EdgeInsetsGeometry? margin;
 final String type;
  const CustomImage(this.image, this.radius, this.margin, this.type, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
          color: white,
          shape: BoxShape.circle,
          border: Border.all(color: white, width: 2)),
      child: CircleAvatar(
        radius: radius,
        backgroundImage: type == "network"
            ? NetworkImage(image) : AssetImage(image),
      ),
    );
  }
}
