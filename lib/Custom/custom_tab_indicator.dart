import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class CustomTabIndicator extends Decoration {
  final double radius;
  final Color color;
  final double indicatorHeight;

  const CustomTabIndicator({
    this.radius = 8,
    this.indicatorHeight = 3,
    this.color = mainColor,
  });

  @override
  CustomPainter createBoxPainter([VoidCallback? onChanged]) {
    return CustomPainter(
      this,
      onChanged,
    );
  }
}

class CustomPainter extends BoxPainter {
  final CustomTabIndicator decoration;

  CustomPainter(
      this.decoration,
      VoidCallback? onChanged,
      ) : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);

    final Paint paint = Paint();
    double xAxisPos = offset.dx + configuration.size!.width/2;
    double yAxisPos = offset.dy + configuration.size!.height - 15/2;
    paint.color=mainColor;

    RRect fullRect = RRect.fromRectAndCorners(
      Rect.fromCenter(
        center: Offset(xAxisPos, yAxisPos),
        width: configuration.size!.width/2 + 70 ,
        height: 5,
      ),
      topLeft:const Radius.circular(15),
      topRight:const Radius.circular(15),
    );
    canvas.drawRRect(fullRect, paint);
  }
}