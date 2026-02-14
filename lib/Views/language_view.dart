import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Custom/language_card.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/bloc_files/language_bloc/language_cubit.dart';
import 'package:fantasy_app/main.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          DeveloperModeChecker.checkAndShowDialog(context);
          DeveloperModeChecker.closeDialog(context);
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: BlocBuilder<LanguageCubit, Locale>(
                  builder: (context, state) {
                    return Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(69, 30, 69, 0),
                                child: SizedBox(
                                    height: 150,
                                    child:
                                        // isValidUrl(bannerModel.appIconLogo)
                                        //     ? SvgPicture.network(
                                        //   bannerModel.appIconLogo!,
                                        //   placeholderBuilder: (context) => SvgPicture.asset(ImagePathConstant.appMainLogo),
                                        //   errorBuilder: (context, url, err) => SvgPicture.asset(ImagePathConstant.appMainLogo),
                                        // )

                                        SvgPicture.asset(
                                            ImagePathConstant.appMainLogo)
                                    // bannerModel.appIconLogo==''? SvgPicture.asset(
                                    //     ImagePathConstant.appMainLogo):SvgPicture.network(bannerModel.appIconLogo??''),
                                    ),
                              ),
                              Text(
                                LocalizationService().getString(
                                    'selectLanguageTitle',
                                    StringConstant.selectLanguageTitle),
                                style: TextThemeFile.white24Bold(context),
                              ),
                              sb(8),
                              Text(
                                LocalizationService().getString(
                                    'selectLanguageSubtitle',
                                    StringConstant.selectLanguageSubtitle),
                                textAlign: TextAlign.center,
                                style: TextThemeFile.white14Poppins(context),
                              ),
                              sb(40),
                              //language card English
                              LanguageCard(
                                title: 'English',
                                value: 'en',
                                groupValue: context
                                    .watch<LanguageCubit>()
                                    .state
                                    .languageCode,
                                onChanged: (value) {
                                  //api call to change language english
                                  if (savedLanguageCode != 'en') {
                                    context
                                        .read<LanguageCubit>()
                                        .changeLanguage(value!, context);
                                    AppPreference.setString(
                                        StringConstant.savedLanguageCode, 'en');
                                  }
                                  //context.read<LanguageCubit>().changeLanguage(value!,context);
                                },
                              ),
                              //language card Hindi
                              LanguageCard(
                                title: 'हिन्दी - Hindi',
                                value: 'hi',
                                groupValue: context
                                    .watch<LanguageCubit>()
                                    .state
                                    .languageCode,
                                onChanged: (value) {
                                  //api call to change language hindi
                                  if (savedLanguageCode != 'hi') {
                                    context
                                        .read<LanguageCubit>()
                                        .changeLanguage(value!, context);
                                    AppPreference.setString(
                                        StringConstant.savedLanguageCode, 'hi');
                                  }
                                  // context.read<LanguageCubit>().changeLanguage(value!,context);
                                },
                              ),
                              const Spacer(),
                              CustomButton(
                                title: LocalizationService().getString(
                                    'continueButton',
                                    StringConstant.continueButton),
                                onPress: () {
                                  callNextScreen(
                                      context, AppRoute.officialPartnerPage);
                                },
                                padding:
                                    const EdgeInsets.only(top: 8, bottom: 8),
                                bgColor: white,
                                height: 50,
                                width: double.infinity,
                                borderRadius: 8,
                                margin: const EdgeInsets.only(
                                    right: 16, left: 16, bottom: 8),
                                textStyle:
                                    TextThemeFile.black16BoldPoppins(context),
                              ),
                              sb(20),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
