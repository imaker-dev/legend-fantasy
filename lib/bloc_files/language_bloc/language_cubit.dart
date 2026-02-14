import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/main.dart';
part 'language_state.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit(String initialLanguageCode) : super(Locale(initialLanguageCode));

  Future<void> changeLanguage(String languageCode,BuildContext context) async {
    await LocalizationService().loadLanguage(languageCode);
    savedLanguageCode =await AppPreference.getString(StringConstant.savedLanguageCode) ??"en";
    emit(Locale(languageCode));
  }
}
