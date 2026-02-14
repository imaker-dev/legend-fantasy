import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'color.dart';

class TextThemeFile {
  //white
  static TextStyle white8Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 8),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white8w600Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 8),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white8MediumPoppins(BuildContext context) {
    return const TextStyle(
      color: white,
      fontWeight: FontWeight.w600,
      fontSize: 8,
    );
  }
  static TextStyle white10PoppinsRegular(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white10MediumPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white10Medium(BuildContext context) {
    return TextStyle(
      color: white,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w500,
    );
  }
  static TextStyle white10SemiBoldPoppins(BuildContext context) {
    return TextStyle(
      color: white,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w600,
      fontFamily: StringConstant.poppins
    );
  }

  static TextStyle white10MediumKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle white10BoldKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontWeight: FontWeight.w700,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle white11Medium(BuildContext context) {
    return const TextStyle(
        color: white,
        fontWeight: FontWeight.w500,
        fontSize: 11,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle text12Kunnari(BuildContext context) {
    return TextStyle(
        fontSize:12,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle white12Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white12NormalPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight:FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white12Medium(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontWeight: FontWeight.w500);
  }


  static TextStyle white12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white12w600Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white12BoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle whiteSemiBold12Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white05Opacity12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: white.withOpacity(0.5),
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white12OpacityPoppins(BuildContext context) {
    return TextStyle(
        color: white.withOpacity(0.6),
        fontSize: 12,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white13NormalPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white14Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white14700Poppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white14w700Kunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }
  static TextStyle white05Opacity14Medium(BuildContext context) {
    return TextStyle(
        color: white.withOpacity(0.5),
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white14MediumPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle lineThroughWhite14(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1,
        decoration: TextDecoration.lineThrough);
  }
  static TextStyle white14BoldLineThrough(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.lineThrough,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }
  static TextStyle white14SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white14SemiBold(BuildContext context) {
    return TextStyle(
      color: white,
      fontSize: ResponsiveUtil.textSize(context, 14),
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle white05Opacity14Poppins(BuildContext context) {
    return TextStyle(
        color: white.withOpacity(0.5),
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white15KunnariBold(BuildContext context) {
    return TextStyle(color: borderColor,fontSize: 15.38,fontWeight: FontWeight.w700,fontFamily: StringConstant.kunnari);
  }

  static TextStyle white14Bold(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle white14BoldKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle white16SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white16BoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white16NormalPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.normal,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white16BoldKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.kunnari);
  }

  static TextStyle white18Bold(BuildContext context) {
    return TextStyle(
      color: white,
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtil.textSize(context, 18),
    );
  }

  static TextStyle textWhite18(BuildContext context) {
    return TextStyle(
        color: white,
        fontSize: ResponsiveUtil.textSize(context, 18),
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white18BoldKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 18),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle white20MediumPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 20),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white20MediumKunnari(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 20),
        fontFamily: StringConstant.kunnari);
  }
  static TextStyle white22SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 22),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle white24Bold(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 22),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle semiBold28Poppins(BuildContext context) {
    return TextStyle(
        fontSize: ResponsiveUtil.textSize(context, 28),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle noDataDesc18NormalPoppins(BuildContext context) {
    return TextStyle(
      color: noDataDesc,
        fontSize: ResponsiveUtil.textSize(context, 18),
        fontWeight: FontWeight.w400,
        fontFamily: StringConstant.poppins);
  }

  //black
  static TextStyle black8Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 8),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black10PoppinsMedium(BuildContext context) {
    return const TextStyle(
        color: black,fontSize: 10,
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins
    );
  }

  static TextStyle underlineBlack10(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins,
        decoration: TextDecoration.underline);
  }

  static TextStyle black10PoppinsRegular(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle textColor10PoppinsRegular(BuildContext context) {
    return TextStyle(
        color: textColor,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle textColor12PoppinsRegular(BuildContext context) {
    return TextStyle(
        color: textColor.withOpacity(0.8),
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle textColor14PoppinsMedium(BuildContext context) {
    return TextStyle(
        color: textColor,
        fontSize: ResponsiveUtil.textSize(context, 14),fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black10PoppinsRegularLogin(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black10MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black9SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 10),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black9MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 10),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black11PoppinsRegular(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 11),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black11(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 11),
        );
  }
  static TextStyle black11MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 11),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black11Medium(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 11),
    );
  }
  static TextStyle matchTimeMediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight:FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black12(BuildContext context) {
    return TextStyle(
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle black12SemiBold(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.w600,
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 12));
  }

  static TextStyle black12NormalPoppins(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.normal,
        fontFamily: StringConstant.poppins,
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle black12Medium(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins,
        color: black, fontSize: ResponsiveUtil.textSize(context, 12));

  }static TextStyle black12w500(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.w500,
        color: black, fontSize: ResponsiveUtil.textSize(context, 12));

  }
  static TextStyle black12MediumPoppins(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins,
        color: black, fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle black12MediumKunnari(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.kunnari,
        color: black, fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle black12Bold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 12));
  }


  static TextStyle black12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black12BoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle teamNameBlack12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black10SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black10BoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle white13BoldPoppins(BuildContext context) {
    return TextStyle(
        color: white,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 13),
    );
  }
  static TextStyle black10Bold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontWeight: FontWeight.bold);
  }
  static TextStyle black13MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black13Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black13(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
         );
  }

  static TextStyle black13Medium(BuildContext context) {
    return TextStyle(
      color: blackBg,
      fontWeight: FontWeight.w400,
      fontSize: ResponsiveUtil.textSize(context, 13),
    );
  }
  static TextStyle black13Bold(BuildContext context) {
    return TextStyle(
      color: blackBg,
      fontWeight: FontWeight.w700,
      fontSize: ResponsiveUtil.textSize(context, 13),
    );
  }
  static TextStyle black13BoldKunnari(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.kunnari
    );
  }
  static TextStyle black13MediumKunnari(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.kunnari
    );
  }
  static TextStyle black13SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black12Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight:FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }


  static TextStyle black14SemiBoldPoppinsFixed(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle lineThroughBlack14(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 14),
        decoration: TextDecoration.lineThrough);
  }

  static TextStyle black14RegularPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle blackBg14RegularPoppins(BuildContext context) {
    return TextStyle(
        color: black,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black14Regular(BuildContext context) {
    return TextStyle(
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 14));
  }

  static TextStyle black14Bold(BuildContext context) {
    return TextStyle(
      fontWeight: FontWeight.bold,
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 14));
  }

  static TextStyle black14MediumPoppins(BuildContext context) {
    return TextStyle(
        color: black,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }


  static TextStyle black14BoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }



  static TextStyle black14SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle blackBg14SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black14SemiBold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14));
  }
  static TextStyle black15SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 15),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black15Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,

        fontSize: ResponsiveUtil.textSize(context, 15),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black16SemiBold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle black16MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontFamily: StringConstant.poppins,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle black16BoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black16SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle black16Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black18Bold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle blackExtraBold18(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 18),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle black18MediumPoppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 18),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle black20Bold(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 20));
  }

  static TextStyle blackBold20Kunnari(BuildContext context) {
    return TextStyle(
        fontSize: ResponsiveUtil.textSize(context, 20),
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle black24(BuildContext context) {
    return TextStyle(
        color: blackBg, fontSize: ResponsiveUtil.textSize(context, 24));
  }

  static TextStyle black24Bold(BuildContext context) {
    return TextStyle(
        color: black,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 24));
  }

  static TextStyle black24BoldKunnari(BuildContext context) {
    return TextStyle(
        color: black,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 24),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 0);
  }

  static TextStyle blackBold24(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 24),
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle blackBold30Poppins(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 30),
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins);
  }
  static TextStyle blackBold30(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontSize: ResponsiveUtil.textSize(context, 30),
        fontWeight: FontWeight.bold,);
  }

  static TextStyle black40Medium(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 40),);
  }
  static TextStyle black40BoldKunnari(BuildContext context) {
    return TextStyle(
        color: blackBg,
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.kunnari,
        fontSize: ResponsiveUtil.textSize(context, 40),);
  }
  static TextStyle bold40Kunnari(BuildContext context) {
    return TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.kunnari,
        fontSize: ResponsiveUtil.textSize(context, 40));
  }
  //active
  static TextStyle activeText9Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 9),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle activeText11NormalPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 11),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText10NormalPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText10Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText11Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText12MediumKunnari(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle activeText12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle activeText12BoldPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle activeText12NormalPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.normal,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText05Normal12Poppins(BuildContext context) {
    return TextStyle(
        color: activeText.withOpacity(0.5),
        fontWeight: FontWeight.normal,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText12Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText12(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.normal,
        fontSize: ResponsiveUtil.textSize(context, 12));
  }
  static TextStyle activeText15Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle activeText14SemiBold(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 14));
  }


  static TextStyle activeText14Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText14MediumPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText14BoldPoppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontWeight: FontWeight.bold,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle activeText16Poppins(BuildContext context) {
    return TextStyle(
        color: activeText,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle lightGrey13SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: lightGrey,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins,
        letterSpacing: 1);
  }
  static TextStyle lightGrey14Poppins(BuildContext context) {
    return TextStyle(
      color: lightGrey,
      fontSize: ResponsiveUtil.textSize(context, 14),
      fontFamily: StringConstant.poppins,);
  }
  static TextStyle lightGrey12NormalPoppins(BuildContext context) {
    return TextStyle(
        color: lightGrey,
        fontWeight: FontWeight.w400,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins,
        letterSpacing: 1);
  }

//green
  static TextStyle green10Poppins(BuildContext context) {
    return TextStyle(
        color: green,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle green12BoldPoppins(BuildContext context) {
    return TextStyle(
        color: green,
        fontWeight: FontWeight.bold,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle green10(BuildContext context) {
    return TextStyle(
      color: green,
      fontSize: ResponsiveUtil.textSize(context, 13),
    );
  }
  static TextStyle green11(BuildContext context) {
    return TextStyle(
      color: green,
      fontSize: ResponsiveUtil.textSize(context, 11),
    );
  }
  static TextStyle green11Medium(BuildContext context) {
    return TextStyle(
      color: green,
      fontWeight: FontWeight.w500,
      fontSize: ResponsiveUtil.textSize(context, 11),
    );
  }
  static TextStyle green11Poppins(BuildContext context) {
    return TextStyle(
      color: green,
      fontFamily: StringConstant.poppins,
      fontSize: ResponsiveUtil.textSize(context, 11),
    );
  }
  static TextStyle green11MediumPoppins(BuildContext context) {
    return TextStyle(
      color: green,
      fontFamily: StringConstant.poppins,fontWeight: FontWeight.w500,
      fontSize: ResponsiveUtil.textSize(context, 11),
    );
  }

  static TextStyle green12Poppins(BuildContext context) {
    return TextStyle(
        color: green,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle green14BoldPoppins(BuildContext context) {
    return TextStyle(
        color: green,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle darkGreen12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: darkGreen,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle textGreen12(BuildContext context) {
    return TextStyle(
      color: green,
      fontSize: ResponsiveUtil.textSize(context, 12),
    );
  }

  static TextStyle lightGreen16SemiBold(BuildContext context) {
    return TextStyle(
        color: green,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }

  static TextStyle green10MediumPoppins(BuildContext context) {
    return TextStyle(
        color: green,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle green10Medium(BuildContext context) {
    return TextStyle(
      color: green,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle lightGreen13Medium(BuildContext context) {
    return TextStyle(
      color: lightGreen,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w500,
    );
  }



  static TextStyle green13MediumPoppins(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w500,
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle green13SemiBoldPoppins(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w600,
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle green13BoldKunnari(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w700,
      fontFamily: StringConstant.kunnari,
    );
  }
  static TextStyle green13Bold(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w700,

    );
  }


  static TextStyle green10MediumKunnari(BuildContext context) {
    return TextStyle(
        color: green,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.kunnari,
        fontWeight: FontWeight.w500,
        letterSpacing: 1);
  }

  static TextStyle textGreen16SemiBoldKunnari(BuildContext context) {
    return TextStyle(
        color: green,
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.kunnari,
        fontSize: ResponsiveUtil.textSize(context, 16),
        letterSpacing: 1);
  }
  static TextStyle green16Bold(BuildContext context) {
    return TextStyle(
        color: skillScoreMainGradient3,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 16));
  }
  static TextStyle lightGreen12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: skillScoreMainGradient3,
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 12),);
  }
  static TextStyle lightGreen10MediumPoppins(BuildContext context) {
    return TextStyle(
        color: skillScoreMainGradient3,
        fontWeight: FontWeight.w500,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 13),);
  }

  static TextStyle darkGreen32Bold(BuildContext context) {
    return TextStyle(
      color: entryPaidDarkGreen,
      fontSize: ResponsiveUtil.textSize(context, 32),
      fontWeight: FontWeight.w700,

    );
  }
  static TextStyle green32Bold(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 32),
      fontWeight: FontWeight.w700,

    );
  }
  static TextStyle darkGreen32BoldKunnari(BuildContext context) {
    return TextStyle(
      color: entryPaidDarkGreen,
      fontSize: ResponsiveUtil.textSize(context, 32),
      fontWeight: FontWeight.w700,
      fontFamily: StringConstant.kunnari

    );
  }
  static TextStyle green32BoldKunnari(BuildContext context) {
    return TextStyle(
      color: skillScoreMainGradient3,
      fontSize: ResponsiveUtil.textSize(context, 32),
      fontWeight: FontWeight.w700,
      fontFamily: StringConstant.kunnari

    );
  }

  //purple
  //red
  static TextStyle red13SemiBoldPoppins(BuildContext context) {
    return TextStyle(
      color: transactionFailedGradient,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w600,
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle red13BoldKunnari(BuildContext context) {
    return TextStyle(
      color: transactionFailedGradient,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w700,
      fontFamily: StringConstant.kunnari,
    );
  }

  static TextStyle red13Bold(BuildContext context) {
    return TextStyle(
      color: transactionFailedGradient,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w700,

    );
  }

  static TextStyle red32Bold(BuildContext context) {
    return TextStyle(
      color: transactionFailedGradient,
      fontSize: ResponsiveUtil.textSize(context, 32),
      fontWeight: FontWeight.w700,

    );
  }
  static TextStyle red32BoldKunnari(BuildContext context) {
    return TextStyle(
        color: transactionFailedGradient,
        fontSize: ResponsiveUtil.textSize(context, 32),
        fontWeight: FontWeight.w700,
        fontFamily: StringConstant.kunnari
    );
  }
  static TextStyle red13MediumPoppins(BuildContext context) {
    return TextStyle(
      color: transactionFailedGradient,
      fontSize: ResponsiveUtil.textSize(context, 13),
      fontWeight: FontWeight.w500,
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle red10(BuildContext context) {
    return TextStyle(
        color: mainColor2, fontSize: ResponsiveUtil.textSize(context, 13));
  }

  static TextStyle textPurple12Underline(BuildContext context) {
    return TextStyle(
        color: mainColor,
        decoration: TextDecoration.underline,
        fontFamily: StringConstant.poppins,
        fontSize: ResponsiveUtil.textSize(context, 12));
  }

  static TextStyle textRed12Poppins(BuildContext context) {
    return TextStyle(
        color: mainColor2,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle textRed14Bold(BuildContext context) {
    return TextStyle(
        color: mainColor2,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor10MediumPoppins(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 10),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor11SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 11),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor14SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor14SemiBold(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),);
  }
  static TextStyle splashBgColor16SemiBold(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16),);
  }
  static TextStyle splashBgColor32SemiBold(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 32),);
  }

  static TextStyle splashBgColor32SemiBoldKunnari(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w700,
        fontSize: ResponsiveUtil.textSize(context, 32),
        fontFamily: StringConstant.kunnari);
  }

  static TextStyle textRed14(BuildContext context) {
    return TextStyle(
        color: mainColor,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle splashBgColor14MediumPoppins(BuildContext context) {
    return TextStyle(
        color: splashBgColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 14),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle red16Medium(BuildContext context) {
    return TextStyle(
        color: mainColor,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontFamily: StringConstant.poppins);
  }

  static TextStyle red16SemiBold(BuildContext context) {
    return TextStyle(
        color: mainColor2,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 16),
        );
  }

  static TextStyle red12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: mainColor2,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle red12SemiBold(BuildContext context) {
    return TextStyle(
      color: mainColor2,
      fontSize: ResponsiveUtil.textSize(context, 12),
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle red12SemiBoldKunnari(BuildContext context) {
    return TextStyle(
        color: mainColor2,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle darkRed12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: Colors.transparent,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        decoration: TextDecoration.underline,
        shadows: const [
          Shadow(
              color: darkRed,
              offset: Offset(0, -8))
        ],
        decorationStyle: TextDecorationStyle.dashed,
        decorationColor:darkRed,
        decorationThickness: 1,
        fontFamily: StringConstant.poppins);
  }

  static TextStyle blue10Poppins(BuildContext context) {
    return TextStyle(
        color: teamLableBg,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }

  /*DashBord TextStyles*/

  static TextStyle topAppbarItemUnSelectedStyle(BuildContext context) {
    return TextStyle(
        fontSize: ResponsiveUtil.textSize(context, 14),
        color: white40,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle tabBarStyle(BuildContext context) {
    return TextStyle(
        fontSize: ResponsiveUtil.textSize(context, 16),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.kunnari,
        letterSpacing: 1);
  }

  static TextStyle lightActiveText05semiBold12Poppins(BuildContext context) {
    return TextStyle(
      color: pointBackupText.withOpacity(0.5),
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontWeight: FontWeight.w600,
        fontFamily: StringConstant.poppins,
         );
  }

  //devinderColor
  static TextStyle devinder12MediumPoppins(BuildContext context) {
    return TextStyle(
        color: devinderColor,
        fontWeight: FontWeight.w500,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle devinder12SemiBoldPoppins(BuildContext context) {
    return TextStyle(
        color: devinderColor,
        fontWeight: FontWeight.w600,
        fontSize: ResponsiveUtil.textSize(context, 12),
        fontFamily: StringConstant.poppins);
  }
  static TextStyle devinder13Poppins(BuildContext context) {
    return TextStyle(
        color: devinderColor,
        fontSize: ResponsiveUtil.textSize(context, 13),
        fontFamily: StringConstant.poppins);
  }
  //dividerGradient2
  static TextStyle dividerGradient24BoldKunnari(BuildContext context) {
    return TextStyle(
      color: dividerGradient2,
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtil.textSize(context, 24),
      fontFamily: StringConstant.kunnari,
    );
  }
  static TextStyle dividerGradient12BoldPoppins(BuildContext context) {
    return TextStyle(
      color: dividerGradient2,
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtil.textSize(context, 12),
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle dividerGradient12MediumPoppins(BuildContext context) {
    return TextStyle(
      color: dividerGradient2,
      fontWeight: FontWeight.w500,
      fontSize: ResponsiveUtil.textSize(context, 12),
      fontFamily: StringConstant.poppins,
    );
  }
  static TextStyle dividerGradient12Medium(BuildContext context) {
    return TextStyle(
      color: dividerGradient2,
      fontWeight: FontWeight.w500,
      fontSize: ResponsiveUtil.textSize(context, 12),
    );
  }
  static TextStyle backUpBoxTitle24BoldKunnari(BuildContext context) {
    return TextStyle(
      color: backUpBoxTitle,
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtil.textSize(context, 24),
      fontFamily: StringConstant.kunnari,
    );
  }
  static TextStyle guruTagLineFontColor16BoldPoppins(BuildContext context) {
    return TextStyle(
      color: scoreBoardPlayerCardBg,
      fontWeight: FontWeight.w800,
      fontSize: ResponsiveUtil.textSize(context, 18),
      fontFamily: StringConstant.poppins,
    );
  }
}
