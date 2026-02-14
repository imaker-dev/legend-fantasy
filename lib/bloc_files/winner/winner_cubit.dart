import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/winner_details_model.dart';
import 'package:fantasy_app/Model/winner_model.dart';
import 'package:fantasy_app/all_repo/winner_repo.dart';

part 'winner_state.dart';

class WinnerCubit extends Cubit<WinnerState> {
  final WinnerDetailsRepo winnerDetailsRepo;
  WinnerCubit(this.winnerDetailsRepo) : super(WinnerInitial());
  WinnerModel winnerModel= WinnerModel();
  WinnerDetailsModel winnerDetailsModel= WinnerDetailsModel();
  //initial state function to get WinnerApi state
  api() async{
      if(await checkInternetConnection()){
        emit(WinnerApi());
      }else{
        emit(NoInternetConnection());
      }
  }
  final cacheManager = CacheManagerLocalData();
  String winnerList="";
  String winnerProfile="";
  String winnerMatch="";
  //get winnerDetailsList api function and manage in various states
  Future<void> winnerDetailsList(dynamic page, dynamic number,dynamic sportId) async {
    winnerList = "winner_list_$sportId";
    try {
      emit(WinnerLoading());
      // Check if cache exists AND is still valid
      if (cacheManager.isValid(winnerList, 5)) {
        emit(WinnerData(cacheManager.getData(winnerList)));
        return;
      }
      // if (kDebugMode) {
      //   print("Cache expired or not found, making API call...");
      // }
      winnerModel = await winnerDetailsRepo.winnerDetailsList(page,number,sportId);
      if (winnerModel.status == 200 || winnerModel.status == 201) {
        cacheManager.storeData(winnerList, winnerModel);
        emit(WinnerData(winnerModel));
      }
      else {
        emit(WinnerError(winnerModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
  //get winnerDetailsList api function get more data
  Future<void> winnerDetailsListGetMore(dynamic page, dynamic number,dynamic sportId) async {
    try {
      winnerModel = await winnerDetailsRepo.winnerDetailsList(page,number,sportId);
      if (winnerModel.status == 200 || winnerModel.status == 201) {
        emit(WinnerData(winnerModel));
      }
      else {
        emit(WinnerError(winnerModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
  //get winnerDetails api function and manage in various states
  Future<void> winnerDetailsApi(dynamic matchId) async {
    winnerMatch = "winner_list_match_$matchId";
    try {
      emit(WinnerLoading());
      // Check if cache exists AND is still valid
      if (cacheManager.isValid(winnerMatch, 5)) {
        emit(WinnerData(cacheManager.getData(winnerMatch)));
        return;
      }
      winnerDetailsModel = await winnerDetailsRepo.winnerDetails(matchId);
      if (winnerDetailsModel.status == 200 || winnerDetailsModel.status == 201) {
        cacheManager.storeData(winnerMatch, winnerDetailsModel);
        emit(WinnerData(winnerDetailsModel));
      }
      else {
        emit(WinnerError(winnerDetailsModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
  //get winnerCompareDetails api function and manage in various states
  Future<void> winnerCompareDetailsApi(dynamic compareId) async {
    winnerProfile = "winnerProfile_$compareId";
    try {
      emit(WinnerLoading());
      // Check if cache exists AND is still valid
      if (cacheManager.isValid(winnerProfile, 5)) {
        emit(WinnerData(cacheManager.getData(winnerProfile)));
        return;
      }
      final data = await winnerDetailsRepo.winnerCompareDetails(compareId);
      if (data.status == 200 || data.status == 201) {
        cacheManager.storeData(winnerProfile, data);
        emit(WinnerData(data));
      }
      else {
        emit(WinnerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
  //get teamsCompare api function and manage in various states
  Future<void> teamsCompareApi(dynamic matchId,dynamic compareId) async {
    try {
      emit(WinnerLoading());
      final data = await winnerDetailsRepo.teamCompare(matchId,compareId);
      if (data.status == 200 || data.status == 201) {
        emit(WinnerData(data));
      }
      else {
        emit(WinnerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
  //get teamsCompareParticular api function and manage in various states
  Future<void> teamsCompareParticularApi(Map<String, dynamic> formData) async {
    try {
      emit(WinnerLoading());
      final data = await winnerDetailsRepo.teamCompareParticular(formData);
      if (data.status == 200 || data.status == 201) {
        emit(WinnerData(data));
      }
      else {
        emit(WinnerError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(WinnerError(StringConstant.internalServerError));
    }
  }
}
