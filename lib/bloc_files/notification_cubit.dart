import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Model/notification_model.dart';
import 'package:fantasy_app/all_repo/notification_repo.dart';
import 'package:fantasy_app/main.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationRepo notificationRepo;
  NotificationCubit(this.notificationRepo) : super(NotificationInitial());
  NotificationModel notificationModel= NotificationModel();
  //initial state function to get NotificationApi state
  api(){
    emit(NotificationApi());
  }
  //get notification api function and manage in various states
  Future<void> notification() async {
    try {
      emit(NotificationLoading());
      notificationModel = await notificationRepo.notificationList();
      if (notificationModel.status == 200 || notificationModel.status == 201) {
        emit(NotificationLoaded(notificationModel));
      }
      else {
        emit(NotificationError(StringConstant.internalServerError));
      }
    } catch (e) {
      print(e);
      emit(NotificationCatchError(e.toString()));
    }
  }
  //to get notification status read or not
  Future<void> notificationRead(String notificationId) async {
    try {
      final data = await notificationRepo.notificationRead(notificationId);
      if (data.status == 200 || data.status == 201) {
        unReadNotification=unReadNotification-1;
        // if (kDebugMode) {
        //   print("notificationModel ${data.message}");
        // }
      }
    } catch (e) {
      emit(NotificationCatchError(e.toString()));
    }
  }
}
