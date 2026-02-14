import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Model/player_stats_model.dart';
import 'package:fantasy_app/all_repo/player_stats_repo.dart';

part 'player_stats_state.dart';

class PlayerStatsCubit extends Cubit<PlayerStatsState> {
  final PlayerStatsRepo playerStatsRepo;
  PlayerStatsCubit(this.playerStatsRepo) : super(PlayerStatsInitial());
  //initial state function to get PlayerStatsApiCalling state
  Future<void> callApi() async{
    emit(PlayerStatsApiCalling());
  }
  //get getPlayerStats api function and manage in various states
  Future<void> getPlayerStats(String playerId,String matchId) async{
    try{
      emit(PlayerStatsLoading());
      PlayerStatsModel playerStatsModel=await playerStatsRepo.getPlayerStats(playerId,matchId);
      if(playerStatsModel.status==ApiConstant.sucess2 || playerStatsModel.status==ApiConstant.sucess1){
        emit(PlayerStatsSucess(playerStatsModel));
      }else{
        emit(PlayerStatsFailure(playerStatsModel.message??StringConstant.internalServerError));
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(PlayerStatsFailure(StringConstant.internalServerError));
    }
  }
  //get getTeamPlayerStats api function and manage in various states
  Future<void> getTeamPlayerStats(String playerId,String teamId) async{
    try{
      emit(PlayerStatsLoading());
      PlayerStatsModel playerStatsModel=await playerStatsRepo.getTeamPlayerStats(playerId,teamId);
      if(playerStatsModel.status==ApiConstant.sucess2 || playerStatsModel.status==ApiConstant.sucess1){
        emit(PlayerStatsSucess(playerStatsModel));
      }else{
        emit(PlayerStatsFailure(playerStatsModel.message??StringConstant.internalServerError));
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(PlayerStatsFailure(StringConstant.internalServerError));
    }
  }
}
