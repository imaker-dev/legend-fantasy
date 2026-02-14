import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/all_repo/settings_repo.dart';
import 'package:fantasy_app/main.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsInitial());
  changeNotification(bool val,String type){
    emit(EnableNotification(val,type));
  }
  Future<void> userSettings(Map<String, dynamic> formData,BuildContext context) async {
    SettingsRepo settingsRepo=SettingsRepo();
    try {
      emit(SettingsLoading());
      final data = await settingsRepo.permissionSettings(formData);
      if (data.status == 200 || data.status == 201) {
        emit(SettingsLoaded(data));
      } else {
        emit(SettingsError(data.message.toString()));
      }
    } catch (e) {
      emit(SettingsError(StringConstant.internalServerError));
    }
  }
  Future<void> fetchUser() async {
    DrawerRepo drawerRepo= DrawerRepo();
    userId = await AppPreference.getString(StringConstant.userId);
    try {
      emit(SettingsLoading());
      final data = await drawerRepo.userData(userId);
      if (data.status == 200 || data.status == 201) {
        minApplicableBonus=data.allowedBonus;
        userWalletBonus=data.data?.accountDetails?.bonus;
        emit(UserDataLoaded(data));
      } else {
        emit(SettingsError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(SettingsError(StringConstant.internalServerError));
    }
  }
}
