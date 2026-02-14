import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/level_model.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

class LevelScreen extends StatefulWidget {
    const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  final DrawerRepo drawerRepo = DrawerRepo();
  LevelModel? levelModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
  create: (context) => DrawerCubit(drawerRepo),
  child: BlocListener<DrawerCubit, DrawerState>(
  listener: (context, state) {
    if (state is DrawerAPI) {
      //api calling to get level
      context.read<DrawerCubit>().level();
    }
    if (state is DrawerLoaded){
      //get api data after api success response
      levelModel= state.data;
    }
    if (state is DrawerError) {
      //throws error message 
      showTopSnackBar(context, StringConstant.internalServerError, errorToast);
    }
  },
  child: BlocBuilder<DrawerCubit, DrawerState>(
  builder: (context, state) {
    if (state is DrawerInitial) {
      //calling DrawerAPI state to call api
      context.read<DrawerCubit>().api();
    }
    return Container(
      width: deviceWidth(context),
        decoration: const BoxDecoration(
        gradient: LinearGradient(
        colors: [mainColor, blackBg],
        begin: Alignment.topLeft, end: Alignment.bottomRight,),
      ),
      child: (state is DrawerLoading)?Center(child: showProgressBar(),):SingleChildScrollView(
        child: ConstrainedBox(
    constraints: BoxConstraints(
    minHeight:deviceHeight(context),),
          child: IntrinsicHeight(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: deviceWidth(context), height: deviceHeight(context)*.41,
                  decoration: const BoxDecoration(
                    image: DecorationImage(image: AssetImage(ImagePathConstant.level,),fit: BoxFit.cover,)
                  ),
                  child: Stack(
                    children: [
                      Padding(padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sb(40),
                            GestureDetector(
                              onTap: (){pop(context);},
                              child: CircleAvatar(
                                radius: 24, backgroundColor: blackBg.withOpacity(.3),
                                child: SvgPicture.asset(
                                  ImagePathConstant.backArrow,
                                  colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                                  height: 28,width: 28,
                                ),
                              ),
                            ),
                            sb(60),
                            Text(StringConstant.myLevel, style: TextThemeFile.white14Poppins(context),),
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [textGrad1, textGrad2,],
                                begin: Alignment.topLeft, end: Alignment.bottomRight,
                              ).createShader(bounds),
                              child: Text(  maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                levelModel?.data?.level?.toUpperCase() ?? "",
                                style: TextStyle(
                                  fontSize: 38, fontFamily: StringConstant.kunnari,
                                  fontWeight:FontWeight.w700, letterSpacing: 1.0, color: white,
                                  shadows: [
                                    Shadow(blurRadius: 1.0,
                                      color: white.withOpacity(0.5),
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(flex:1,child: Container()),
                          Expanded(flex:1,
                            child: Align(   alignment: Alignment.bottomRight,
                                child: Image.asset(ImagePathConstant.imageLevel,fit: BoxFit.cover,)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                divider()   ,
                sb(15),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(StringConstant.myProgress,
                    style: TextThemeFile.white14700Poppins(context),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 8),
                  child: Row(
                    children: [
                       Container(height: 35,width: 35,
                         padding: const EdgeInsets.all(2),
                         decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(5),
                         color: borderColor.withOpacity(.2)),
                         child: Lottie.asset('assets/drawer_icons/hour_glass.json'),
                       ) ,
                      sbw(12),
                      Flexible(
                        child: Text(levelModel?.data?.expiryMessage ??"",
                          style: TextThemeFile.white05Opacity14Medium(context),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 410,
                  child: Stack(
                    children: [
                      Positioned(top: 60, right: 20,
                        child: _buildTextWithCoins(deviceWidth(context)*.54,levelModel?.data?.reqForNext?.message ??"", 143, gradButton1),
                      ),
                      Positioned(
                        bottom: 100, left: 0, right: 0,
                        child: _buildProgressBar(levelModel?.data?.reqForNext?.threshold ??0,levelModel?.data?.legendCoins,levelModel?.data?.reqForNext?.isLastLevel ??false),
                      ),
                      Positioned(
                        top: 118, right: 30,
                        child: SizedBox(height: 165,
                          child: CustomPaint(
                            painter: DashedLinePainter(dashHeight: 5, dashSpace: 4, color:gradButton1), // White dashed line
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      );
  },
),
),
)
    );
  }

  //text widget with coins
  Widget _buildTextWithCoins(double width,String text, int coins, Color borderColor) {
    return Container(width:width,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        //color: green,
        border: Border.all(color: borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(1),
      ),
      child: Text(text,style:TextThemeFile.white12BoldPoppins(context) ,softWrap: true,),
    );
  }

  //progress dot to show progress
  Widget _buildProgressDot() {
    return Container(
      width: 20, height: 20,
      decoration:  BoxDecoration(
        color: white.withOpacity(.6),
        shape: BoxShape.circle,
          border: Border.all(color: white, width: 2)
      ),
    );
  }

  //customize progress bar for level
  Widget _buildProgressBar(int levelTotalCount,dynamic levelAchieveCount,bool isLastLevel) {
    double progress = levelTotalCount > 0
        ? 1 - ((levelTotalCount - levelAchieveCount) / levelTotalCount) : 0.0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(ImagePathConstant.purpleFlag),
              Image.asset(ImagePathConstant.orangeFlag),
            ],
          ),
        ),
        Stack(
          alignment: Alignment.center, clipBehavior: Clip.none,
          children: [
            Container(height: 8,
            width: deviceWidth(context),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  progressLevel, mainColor,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )),
            ),
            isLastLevel?Positioned(top: -6, right: 20,
                child:  _buildProgressDot()):   Positioned(top: -6, left:  (deviceWidth(context) - 90) * progress,
                child:  _buildProgressDot()),
            isLastLevel?Container():   Positioned(top: 20,
              left: (deviceWidth(context)*.9 - 180) * progress,
              child: _buildTooltip(progress,levelAchieveCount),
            ),
          ],
        ),
      ],
    );
  }

  Alignment? arrowAlignment;

  EdgeInsets? arrowMargin;

  Widget _buildTooltip(double progress,dynamic levelAchieveCount) {
    // Adjust arrow position based on progress
    if (progress <= 0.2) {
      arrowAlignment = Alignment.topLeft;
      arrowMargin = const EdgeInsets.only(left: 8);
    } else if (progress <= 0.8) {
      arrowAlignment = Alignment.topRight;
      arrowMargin = const EdgeInsets.only(right: 8);
    } else {
      arrowAlignment = Alignment.topCenter;
      arrowMargin = EdgeInsets.zero;
    }
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Stack(clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: deActiveBtn.withOpacity(.1),
              border: Border.all(color: deActiveBtn, width: 1.5),
              borderRadius: BorderRadius.circular(1),
            ),
            child: Row(
              children: [
                Text(
                 StringConstant.youPresent, style: TextThemeFile.white13NormalPoppins(context),
                ),
                sbw(8),
                SvgPicture.asset(ImagePathConstant.goldStar,height: 20,width: 20,),
                sbw(4),
                Text(
                  levelAchieveCount.toString(), style: TextThemeFile.white12w600Poppins(context),
                ),
              ],
            ),
          ),
          // Positioned arrow on top of tooltip
          Positioned(
            top: -8,
            left: (400 - 10) / 3  * progress,
            child: CustomPaint(
              size: const Size(18, 10),
              painter: TooltipArrowPainter(deActiveBtn),
            ),
          ),
        ],
      ),
    );
  }
}