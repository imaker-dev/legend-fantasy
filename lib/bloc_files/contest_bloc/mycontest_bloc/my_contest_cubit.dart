import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'my_contest_state.dart';

class MyContestCubit extends Cubit<MyContestState> {
  final ContestListRepo contestListRepo;
  IO.Socket? _socket;
  MyContestCubit(this.contestListRepo) : super(MyContestInitial());
  MySubscribeContestModel subscribeContestModel= MySubscribeContestModel();
  TeamModel teamModel =TeamModel();
  //initial state function to get MyContestApiCalling state
  Future<void> callAPI() async {
    emit(MyContestApiCalling());
  }
  //get api function of getJoinedContest and manage in various states
  Future<void> getJoinedContest(String matchId) async {
    try {
      emit(MyContestLoading());
       subscribeContestModel = await contestListRepo.getJoinedContestList(matchId);
      if (subscribeContestModel.status == ApiConstant.sucess1 ||
          subscribeContestModel.status == ApiConstant.sucess2) {
        userCreateTeamList(subscribeContestModel,matchId);
      } else {
        emit(MyContestFailure( StringConstant.internalServerError));
      }
    } catch (e) {
      emit(MyContestFailure(StringConstant.internalServerError));
    }
  }
  //update joined contest points- real time
  Future<void> initializeSocketSubscribeContest(String matchID) async {
    final token = await AppPreference.getString(StringConstant.authToken);
    final userId = await AppPreference.getString(StringConstant.userId);
    var socketHeader=getSocketHeaders(token??'');
    _socket = IO.io("${UrlKeys.mainUrl}/", <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
      'autoConnect': false,
    });
    _socket?.onConnect((_) {
      // if (kDebugMode) {
      //   print('Socket connected updateSubscribeContest');
      // }
    });
    _socket?.on(ApiConstant.updateSubscribeContestSocket, (data) {
      // if (kDebugMode) {
      //   print('updateSubscribeContest update received: $data');
      // }
      try {
        subscribeContestModel = MySubscribeContestModel.fromJson(data); // Parse the data
        emit(MyContestSucess(subscribeContestModel,teamModel));
      } catch (e) {
        emit(MyContestFailure( StringConstant.internalServerError));
      }
    });
    final data = {
      "userId": userId,
      "matchId": matchID,
    };
    _socket?.onDisconnect((_) {/*if (kDebugMode) {
     // print('Socket disconnected updateSubscribeContest');
    }*/} );
    _socket?.connect();
    _socket?.emit('updateSubscribeContest', data);
  }
  //socket dispose
  @override
  Future<void> close() {
    _socket?.disconnect();
    _socket?.dispose();
    return super.close();
  }
  //get api function of userCreateTeamList and manage in various states
  Future<void> userCreateTeamList(MySubscribeContestModel subscribeContestModel,String matchId) async {
    try {
      MyTeamRepo myteamRepo = MyTeamRepo();
      emit(MyContestLoading());
       teamModel = await myteamRepo.getJoinedTeam(matchId);
      if (teamModel.status == ApiConstant.sucess1 ||
          teamModel.status == ApiConstant.sucess2) {
      emit(MyContestSucess(subscribeContestModel,teamModel));}
      else{
        emit(MyContestFailure(teamModel.message??''));
      }
    } catch (e) {
      emit(MyContestFailure(StringConstant.internalServerError));
    }
  }
}
