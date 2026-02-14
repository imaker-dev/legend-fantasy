import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class PlayerAvatar extends StatelessWidget {
  final String imagePath;
  final String country;

  const PlayerAvatar({
    super.key,
    required this.imagePath,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40, width: 40,
          decoration: BoxDecoration(
              image:  DecorationImage(fit: BoxFit.contain,
                  image: NetworkImage(imagePath)),
              border: Border.all(color: activeText, width: 1.5),
              borderRadius: BorderRadius.circular(300)),
        )
      ],
    );
  }
}
