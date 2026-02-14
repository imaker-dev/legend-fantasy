import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/main.dart';

class OfficialPartnerView extends StatelessWidget {
  const OfficialPartnerView({super.key});
  @override
  Widget build(BuildContext context) {
    bool sportIconAvailable = bannerModel.sportsIcon == "" ? false : true;
    bool bgImageAvailable = bannerModel.playersImage == "" ? false : true;
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: deviceHeight(context),
            width: deviceWidth(context),
            decoration: const BoxDecoration(color: splashBgColor),
            child: Image.asset(
              ImagePathConstant.officialPartnerBg1,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
              child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(30, 30, 30, 0),
                child: SizedBox(
                  height: 150,
                  child: SvgPicture.asset(ImagePathConstant.appMainLogo),
                ),
              ),
              Text(
                  LocalizationService()
                      .getString('fantasySport', StringConstant.fantasySport),
                  textAlign: TextAlign.center,
                  style: TextThemeFile.textWhite18(context)),
              sb(10),
              Container(
                //color: Colors.green
                margin: const EdgeInsets.fromLTRB(16, 5, 16, 0),
                child: sportIconAvailable
                    ? Image.asset(
                        width: deviceWidth(context),
                        ImagePathConstant.fantasySport,
                        fit: BoxFit.contain,
                      )
                    : CachedNetworkImage(
                        imageUrl: bannerModel.sportsIcon ?? '',
                        errorWidget: (context, url, err) => Image.asset(
                          ImagePathConstant.fantasySport,
                        ),
                        placeholder: (context, url) => Image.asset(
                          ImagePathConstant.fantasySport,
                        ),
                      ),
              ),
              Expanded(child: Container()),
              Container(
                  decoration: BoxDecoration(boxShadow: [
                    BoxShadow(
                      color: black.withOpacity(0.5),
                      blurRadius: 10, // Set the amount of blur
                      offset: const Offset(0, 4),
                    )
                  ]),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: CustomButton(
                      title: LocalizationService().getString(
                          'continueButton', StringConstant.continueButton),
                      onPress: () {
                        callNextScreen(context, AppRoute.loginWidgetPage);
                      },
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                      bgColor: white,
                      height: getHeight(50, context),
                      width: double.infinity,
                      borderRadius: 8,
                      textStyle: TextThemeFile.black16BoldPoppins(context),
                    ),
                  )),
            ],
          ))
        ],
      ),
    );
    /*return Scaffold(
      backgroundColor: mainColor,
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(69, 30, 69, 0),
                      child: bannerModel.appIconLogo==''? SvgPicture.asset(
                        ImagePathConstant.appMainLogo,
                      ):SvgPicture.network(bannerModel.appIconLogo??''),
                    ),
                    Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(begin: Alignment.topCenter,
                            end: Alignment.bottomCenter, colors: [transparent, blackBg],
                          ),
                        ),
                        child: Column(
                          children: [
                            //dynamic image from api 
                            bannerModel.playersImage=="" ? Image.asset(
                              ImagePathConstant.allTeamInImage,
                              height: deviceHeight(context) * .35,
                            ) : CachedNetworkImage(
                              height: deviceHeight(context) * .35,
                              imageUrl: bannerModel.playersImage??'',
                              placeholder: (context,url)=> Image.asset(ImagePathConstant.allTeamInImage,height: deviceHeight(context) * .35,),
                              errorWidget: (context,url,err) => Image.asset(ImagePathConstant.allTeamInImage,height: deviceHeight(context) * .35,),
                            ),
                            Container(
                              decoration: const BoxDecoration(color: blackBg, boxShadow: [
                                BoxShadow(color: blackBg, blurRadius: 60,
                                    spreadRadius: 100, offset: Offset(0, 60))
                              ]),
                              child: Column(
                                children: [
                                 sb(30),
                                  Text(
                                  LocalizationService().getString('fantasySport',StringConstant.fantasySport),
                                      textAlign: TextAlign.center, style: TextThemeFile.textWhite18(context)),
                                  Container(
                                    width: deviceWidth(context),
                                    height: deviceHeight(context) * 0.16,
                                    margin: const EdgeInsets.fromLTRB(16, 5, 16, 0),
                                    child: AspectRatio(aspectRatio: 16 / 9,
                                      //dynamic image from api
                                      child:bannerModel.sportsIcon=="" ? Image.asset(
                                        width: deviceWidth(context),
                                        ImagePathConstant.fantasySport, fit: BoxFit.contain,
                                      ) :CachedNetworkImage(imageUrl: bannerModel.sportsIcon??'',
                                      errorWidget: (context,url,err)=> Image.asset( ImagePathConstant.fantasySport,),
                                      placeholder: (context,url) => Image.asset( ImagePathConstant.fantasySport,),)  ,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(color: blackBg,
                            child: Padding(padding: const EdgeInsets.all(16.0),
                              child: CustomButton(
                                title: LocalizationService().getString('continueButton',StringConstant.continueButton) ,
                                onPress: () {
                                 callNextScreen(context, AppRoute.loginWidgetPage);
                                },
                                padding: const EdgeInsets.only(top: 8, bottom: 8),
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                bgColor: white, height: getHeight(50, context),
                                width: double.infinity, borderRadius: 8,
                                textStyle: TextThemeFile.black16BoldPoppins(context),
                              ),
                            )),
                      ),
                    )
                  ],
                ),
              ),
            );
          }),
    );*/
  }
}

class OfficialPartnerView1 extends StatelessWidget {
  const OfficialPartnerView1({super.key});

  @override
  Widget build(BuildContext context) {
    bool sportIconAvailable = bannerModel.sportsIcon == "" ? false : true;
    bool bgImageAvailable = bannerModel.playersImage == "" ? false : true;
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    return Scaffold(
      backgroundColor: splashBgColor,
      body: Container(
        width: deviceWidth(context),
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(ImagePathConstant.officialPartnerBg),
                fit: BoxFit.fill)),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
              child: SizedBox(
                height: 150,
                width: deviceWidth(context) * 0.7,
                child: SvgPicture.asset(ImagePathConstant.appMainLogo),
              ),
            ),
            sb(12),
            Expanded(
              child: Stack(
                children: [
                  SizedBox(
                    child: bgImageAvailable
                        ? CachedNetworkImage(
                            imageUrl: bannerModel.playersImage ?? '',
                            fit: BoxFit.cover,
                            errorWidget: (context, url, err) => Image.asset(
                              ImagePathConstant.officialPartnerBg1,
                              fit: BoxFit.cover,
                            ),
                            placeholder: (context, url) => Image.asset(
                              ImagePathConstant.officialPartnerBg1,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Image.asset(
                            ImagePathConstant.officialPartnerBg1,
                            fit: BoxFit.cover,
                          ),
                  ),
                  Positioned(
                      bottom: 0,
                      right: 0,
                      left: 0,
                      child: ClipPath(
                        clipper: SemiCircleClipper(),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 150, sigmaY: 150),
                          child: Container(
                            padding: const EdgeInsets.only(
                                top: 120, left: 16, right: 16),
                            width: deviceWidth(context),
                            decoration: BoxDecoration(
                              color: splashBgColor.withOpacity(.4),
                              //borderRadius: BorderRadius.only(topLeft: Radius.circular(1000),topRight: Radius.circular(1000))
                            ),
                            child: Column(
                              children: [
                                Text(
                                    LocalizationService().getString(
                                        'fantasySport',
                                        StringConstant.fantasySport),
                                    textAlign: TextAlign.center,
                                    style: TextThemeFile.textWhite18(context)),
                                sb(20),
                                Container(
                                  //color: Colors.green
                                  margin:
                                      const EdgeInsets.fromLTRB(16, 5, 16, 0),
                                  child: sportIconAvailable
                                      ? Image.asset(
                                          width: deviceWidth(context),
                                          ImagePathConstant.fantasySport,
                                          fit: BoxFit.contain,
                                        )
                                      : CachedNetworkImage(
                                          imageUrl:
                                              bannerModel.sportsIcon ?? '',
                                          errorWidget: (context, url, err) =>
                                              Image.asset(
                                            ImagePathConstant.fantasySport,
                                          ),
                                          placeholder: (context, url) =>
                                              Image.asset(
                                            ImagePathConstant.fantasySport,
                                          ),
                                        ),
                                ),
                                sb(43),
                                Container(
                                    child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: CustomButton(
                                    title: LocalizationService().getString(
                                        'continueButton',
                                        StringConstant.continueButton),
                                    onPress: () {
                                      callNextScreen(
                                          context, AppRoute.loginWidgetPage);
                                    },
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8),
                                    margin:
                                        const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    bgColor: white,
                                    height: getHeight(50, context),
                                    width: double.infinity,
                                    borderRadius: 8,
                                    textStyle: TextThemeFile.black16BoldPoppins(
                                        context),
                                  ),
                                )),
                              ],
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SemiCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(0, 150); // Start at the bottom-left
    path.quadraticBezierTo(
      size.width / 2, 0, // Control point (middle-top)
      size.width, 150, // End point (bottom-right)
    );
    path.lineTo(size.width, size.height);
    //path.moveTo(0, 55);

    path.lineTo(
      0,
      size.height,
    ); // Close the path

    return path;
  }

  @override
  bool shouldReclip(SemiCircleClipper oldClipper) => false;
}
