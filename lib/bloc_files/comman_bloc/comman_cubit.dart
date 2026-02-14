import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/all_repo/cricket_repo.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/main.dart';

part 'comman_state.dart';

class CommanCubit extends Cubit<CommanState> {
  final CommanRepo commanRepo;
  CommanCubit(this.commanRepo) : super(CommanInitial());
  CricketRepo cricketRepo=CricketRepo();
  //initial state function to get CommanApiCalling state
  Future<void> callApi() async{
    emit(CommanApiCalling());
  }
  SportModel sportModel= SportModel();
  BannerModel bannerModel= BannerModel();
  //get web url api function and manage in various states
  Future<void> getUrls() async{
    try{
      emit(CommanLoading());
      Map<String,dynamic> data=await commanRepo.getUrls();
      if(data['status']==ApiConstant.sucess1 || data['status']==ApiConstant.sucess2){
        screenShotPermission=data['data'][0]['screenShotPermission'];
        AppPreference.setString(StringConstant.termsConditionsUrl, data['data'][0]['termsconditions']);
        AppPreference.setString(StringConstant.legalityUrl, data['data'][0]['legality']);
        AppPreference.setString(StringConstant.privacyPolicyUrl, data['data'][0]['privacypolicy']);
        Map<String,dynamic> resultData=data['data'][0];
        emit(CommanSucess(resultData));
      }else{
        emit(CommanFailure(StringConstant.internalServerError));
      }
    }catch(e){
      emit(CommanFailure(StringConstant.internalServerError));
    }
  }
  //get sport api function and manage in various states
  Future<void> sportView() async{
    try{
      emit(CommanLoading());
      if(userId != null && (userId?.isNotEmpty??false)){
        LiveScoreRepo dashboardRepo=LiveScoreRepo();
        dashboardRepo.getNotificationCount();
      }
      sportModel=await commanRepo.getSportView();
      if(sportModel.status==ApiConstant.sucess2 || sportModel.status==ApiConstant.sucess1){
        emit(CommanSportSucess(bannerModel,sportModel));
      }else{
        emit(CommanFailure(StringConstant.internalServerError));
      }
    }catch(e){
      emit(CommanFailure(StringConstant.internalServerError));
    }
  }
  //get banner api function and manage in various states
  Future<void> banner() async{
    try{
      emit(CommanLoading());
      bannerModel=await cricketRepo.banners();
      if(bannerModel.status==ApiConstant.sucess2 || bannerModel.status==ApiConstant.sucess1){

        emit(CommanSportSucess(bannerModel,sportModel));
      }else{
        emit(CommanFailure(StringConstant.internalServerError));
      }
    }catch(e){
      emit(CommanFailure(StringConstant.internalServerError));
    }
  }
  //get banner api function and manage in various states
  Future<void> verifyMasterPassword(String masterPassword) async{
    try{
      emit(CommanLoading());
      Map<String,dynamic> data=await commanRepo.verifyMasterPassword(masterPassword);
      if(data['status']==ApiConstant.sucess2 || data['status']==ApiConstant.sucess1){
        AppPreference.setString(StringConstant.licenseKey, masterPassword);
        emit(CommanSucess(data));
      }else{
        emit(CommanFailure(data['message']));
      }
    }catch(e){
      emit(CommanFailure(StringConstant.internalServerError));
    }
  }

  Future<void> onProgress() async{
    emit(CommanLoading());
  }
  Future<void> onFail() async{
    emit(CommanFailure(''));
  }
  Future<void> onProcessComplete() async{
    emit(CommanSucess({}));
  }
}
