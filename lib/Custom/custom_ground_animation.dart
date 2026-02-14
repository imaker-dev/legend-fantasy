import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/main.dart';

class CustomGroundAnimation extends StatefulWidget {
  const CustomGroundAnimation({super.key});

  @override
  State<CustomGroundAnimation> createState() => _CustomGroundAnimationState();
}
class _CustomGroundAnimationState extends State<CustomGroundAnimation> {
  double _leftPosition = 0;
  Timer? _timer;
  final Random _random = Random();
  double _bottomPosition = 50;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      setState(() {
        _leftPosition = _random.nextDouble() * (MediaQuery
            .of(context).size.width - 100);
        _bottomPosition = _random.nextDouble() * (MediaQuery
            .of(context).size.height - 100);
      });
    });
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return   Container(
      width: deviceWidth(context),
      height: deviceHeight(context)-150,
      margin:const EdgeInsets.only(bottom: 80),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 2000),
            left: _leftPosition,
            bottom: _bottomPosition,
            child:  SizedBox(
              height: initialTab==0?40:65,
              width: initialTab==0?40:65,
              child: Lottie.asset(
                initialTab==0? ImagePathConstant.cricketLottie:ImagePathConstant.footballLottie,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
