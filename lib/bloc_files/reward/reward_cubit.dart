import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/reward_coin_history_model.dart';
import 'package:fantasy_app/all_repo/reward_repo.dart';
import 'package:fantasy_app/main.dart';

part 'reward_state.dart';

class RewardCubit extends Cubit<RewardState> {
  //initialize reward repository
  final RewardRepo rewardRepo;
  RewardCubit(this.rewardRepo) : super(RewardInitial());
  //initialize RewardCoinHistoryModel to get data according to api response
  RewardCoinHistoryModel rewardCoinHistoryModel= RewardCoinHistoryModel();
  //function created to get RewardApiCallingState
  api() async{
    if(await checkInternetConnection()){
      emit(RewardApiCallingState());
    }else{
      emit(NoInternetConnection());
    }

  }
 //getting api function of reward history and manage state wise
  Future<void> rewardHistory(dynamic page, dynamic limit) async{
    try{
      emit(RewardLoadingState());
        rewardCoinHistoryModel= await rewardRepo.getCoinHistory(page,limit);
      if(rewardCoinHistoryModel.status == ApiConstant.sucess1 || rewardCoinHistoryModel.status == ApiConstant.sucess2){
        AppPreference.setString(StringConstant.totalLegendCoins,
            rewardCoinHistoryModel.totalLegendCoins.toString());
        emit(RewardSuccess(rewardCoinHistoryModel));
      }else{
        emit(RewardErrorState(rewardCoinHistoryModel.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(RewardErrorState(StringConstant.internalServerError));
    }
  }
  //getting api function of reward history and manage state wise - removed loader
  Future<void> rewardHistoryMore(dynamic page, dynamic limit) async{
    try{
      rewardCoinHistoryModel= await rewardRepo.getCoinHistory(page,limit);
      if(rewardCoinHistoryModel.status == ApiConstant.sucess1 || rewardCoinHistoryModel.status == ApiConstant.sucess2){
        emit(RewardSuccess(rewardCoinHistoryModel));
      }else{
        emit(RewardErrorState(rewardCoinHistoryModel.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(RewardErrorState(StringConstant.internalServerError));
    }
  }
  //getting api function of reward shop and manage state wise
  Future<void> allReward() async{
    try{
      if (!isClosed) emit(RewardLoadingState());
      var data= await rewardRepo.rewardAll();
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        if (!isClosed)  emit(RewardSuccess(data));
      }else{
        if (!isClosed)  emit(RewardErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      if (!isClosed)   emit(RewardErrorState(StringConstant.internalServerError));
    }
  }
  //getting api function of my reward and manage state wise
  Future<void> myRewards() async{
    try{
      emit(RewardLoadingState());
      var data= await rewardRepo.myRewards();
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        AppPreference.setString(StringConstant.totalLegendCoins,
            data.rewardData?.legendCoins.toString());
        emit(RewardSuccess(data));
      }else{
        emit(RewardErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(RewardErrorState(StringConstant.internalServerError));
    }
  }
  //getting api function of claim reward and manage state wise
  Future<void> claimReward(dynamic productId,dynamic legendCoins) async{
    try{
      emit(RewardLoadingState());
      var data= await rewardRepo.rewardClaim(productId, legendCoins);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        AppPreference.setString(StringConstant.totalLegendCoins,
            data.rewardData?.legendCoins.toString());
        totalLegendCoins = await AppPreference.getString(StringConstant.totalLegendCoins);
        emit(RewardSuccess(data));
      }else{
        emit(RewardErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(RewardErrorState(StringConstant.internalServerError));
    }
  }
}


