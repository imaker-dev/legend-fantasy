import 'dart:async';
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/live_score_model.dart';
import 'package:fantasy_app/Model/score_card_model.dart';
import 'package:fantasy_app/Model/score_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'live_score_state.dart';

class LiveScoreCubit extends Cubit<LiveScoreState> {
  LiveScoreRepo liveScoreRepo;
  IO.Socket? _socket;
  Timer? _ballRemovalTimer; // Timer for removing balls after 10 seconds
  LiveScoreCubit(this.liveScoreRepo) : super(LiveScoreInitial());
  TeamModel teamModel= TeamModel();
  ScoreCardModel scoreCardModel= ScoreCardModel();
  //initial state function to get LiveScoreAPI state
  api() async{
    if(await checkInternetConnection()){
      emit(LiveScoreAPI());
    }else{
      emit(NoInternetConnection());
    }

  }
  LiveScoreModel liveScoreModel= LiveScoreModel();
  ScoreModel scoreModel= ScoreModel();
  //dashboard middle screen live score socket to get live updates
  Future<void> initializeSocket() async {
    final token = await AppPreference.getString(StringConstant.authToken);
    var socketHeader=getSocketHeaders(token??'');
    _socket = IO.io("${UrlKeys.mainUrl}/" , <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
      'autoConnect': false,
    });
    _socket?.onConnect((_) {
      // if (kDebugMode) {
      //   print('Socket connected');
      // }
    });
    _socket?.on(ApiConstant.liveScoreSocket, (data) {
      // if (kDebugMode) {
      //   print('Live score update received: $data');
      // }
      try {
        liveScoreModel = LiveScoreModel.fromJson(data); // Parse the data
        emit(LiveScoreData(liveScoreModel));
      } catch (e) {
        // if (kDebugMode) {
        //   print(e.toString());
        // }
        emit(LiveScoreError('Failed to parse live score data'));
      }
    });
    _socket?.onDisconnect((_) {
      // if (kDebugMode) {
      //   print('Socket disconnected');
      // }
    });
    _socket?.connect();
    _socket?.emit('liveScore');
  }
    //ball remove after over with time 10 sec
  void startBallRemovalTimer(LiveScoreModel liveScoreData) {
    _ballRemovalTimer?.cancel();
    _ballRemovalTimer = Timer(const Duration(seconds: 10), () {
      liveScoreData.data?.forEach((match) {
        match.overSummaryList?.forEach((over) {
          List<String> summaryItems =  ["","","","","",""];
          summaryItems = match.overSummaryList?.first.oSummary.trim().split(" ");
                    if(  summaryItems.length >=6){
                      over.oSummary = '';
                    }
        });
      });
      // if (kDebugMode) {
      //   print("liveScoreModel ${liveScoreData.data?.length}");
      // }
      emit(LiveScoreData(liveScoreData));
    });
  }
 //on dispose method socket close
  @override
  Future<void> close() {
    _ballRemovalTimer?.cancel();
    _socket?.disconnect();
    _socket?.dispose();
    return super.close();
  }
  //particular match live score socket to get live updates
  Future<void> initializeSocketLiveOvers(String matchID) async {
    final token = await AppPreference.getString(StringConstant.authToken);
    var socketHeader=getSocketHeaders(token??'');
    _socket = IO.io("${UrlKeys.mainUrl}/" , <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
      'autoConnect': false,
    });
    _socket?.on('connect', (_) {
      // if (kDebugMode) {
      //   print('Connected to WebSocket');
      // }
    });
    _socket?.on('connect_error', (data) {
      // if (kDebugMode) {
      //   print('Connection Error: $data');
      // }
    });
    _socket?.on(ApiConstant.liveMatchSocket, (data) {
      // if (kDebugMode) {
      //  // print('Live score update received: $data');
      //   print('live score');
      //   // log(data);
      // }
      try {
        var scoreData = ScoreModel.fromJson(data);
        emit(LiveScoreData(scoreData));
      } catch (e) {
        // if (kDebugMode) {
        //   print(e);
        // }
        emit(LiveScoreError('Failed to parse live score data'));
      }
    });
    _socket?.onDisconnect((_) {
      // if (kDebugMode) {
      //   print('Socket disconnected');
      // }
    });
    // Manually connect the socket
    _socket?.connect();
    _socket?.emit('liveMatch', matchID);
  }
  //get api function of live score matches and manage in various states
  Future<void> liveScore() async {
    try {
      emit(LiveScoreLoading());
      final liveScoreModel = await liveScoreRepo.liveScoreData();
      if (liveScoreModel.status == 200 || liveScoreModel.status == 201) {
        emit(LiveScoreData(liveScoreModel));
      } else {
        emit(LiveScoreError(liveScoreModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LiveScoreError(StringConstant.internalServerError));
    }
  }
  //get api function of live score particular match and manage in various states
  Future<void> liveScoreMatch(String matchId) async {
    try {
      emit(LiveScoreLoading());
      final scoreData = await liveScoreRepo.liveScoreDataMatch(matchId);
      if (scoreData.status == 200 || scoreData.status == 201) {
        AppPreference.setString("matchID", scoreData.data?.matchId.toString());
        emit(LiveScoreData(scoreData));
      } else {
        emit(LiveScoreError(StringConstant.internalServerError));
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(LiveScoreError(StringConstant.internalServerError));
    }
  }
  //get api function of player scoreboard and manage in various states
  Future<void> scoreBoard(String matchId) async {
    try {
      emit(LiveScoreLoading());
       scoreCardModel = await liveScoreRepo.scoreBoardData(matchId);
      if (scoreCardModel.status == 200 || scoreCardModel.status == 201) {
        getMyTeam(scoreCardModel,matchId);
      } else {
        emit(LiveScoreError(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LiveScoreError(StringConstant.internalServerError));
    }
  }
  //particular match live scoreboard player socket to get live updates
  Future<void> initializeSocketScoreBoard(String matchID) async {
    final token = await AppPreference.getString(StringConstant.authToken);
    var socketHeader=getSocketHeaders(token??'');
    _socket = IO.io("${UrlKeys.mainUrl}/", <String, dynamic>{
      'transports': ['websocket'],
      'auth': socketHeader,
      'autoConnect': false,
    });
    _socket?.on('connect', (_) {
      // if (kDebugMode) {
      //   print('Connected to WebSocket player score');
      // }
    });
    _socket?.on('connect_error', (data) {
      // if (kDebugMode) {
      //   print('Connection Error player score: $data');
      // }
    });
    _socket?.on(ApiConstant.updateScoreBoardSocket, (data) {
      // if (kDebugMode) {
      //   print('Live score player score: $data');
      // }
      // log('data player score: $data');
      try {
        ScoreCardModel oldData=scoreCardModel;
         scoreCardModel = ScoreCardModel.fromJson(data);
        for (var newItem in scoreCardModel.data??[]) {
          var oldItem = oldData.data?.firstWhere(
                  (old) => old.inningsId == newItem.inningsId,
              orElse: () => ScoreCardData());
          if (oldItem?.inningsId != null) {
            newItem.isExpand = oldItem?.isExpand;
          }
        }
        emit(LiveScoreGetTeam(scoreCardModel,teamModel));
        log('data player score data: $data');
      } catch (e) {
        // if (kDebugMode) {
        //   print(e);
        // }
        emit(LiveScoreError('Failed to parse live score data'));
      }
    });
    _socket?.onDisconnect((_) {
      // if (kDebugMode) {
      //   print('Socket disconnected');
      // }
    });
    // Manually connect the socket
    _socket?.connect();
    _socket?.emit('updateScoreboard', matchID);
  }
  //get api function of joined team and manage in various states
  Future<void> getMyTeam(var data,String matchId) async {
    try {
      MyTeamRepo myTeamRepo=MyTeamRepo();
      teamModel = await myTeamRepo.getJoinedTeam(matchId);
      if (teamModel.status == ApiConstant.sucess1 ||
          teamModel.status == ApiConstant.sucess2) {
        emit(LiveScoreGetTeam(data,teamModel));
      } else {
        emit(LiveScoreError( StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LiveScoreError(StringConstant.internalServerError));
    }
  }
   //select team score update data
  Future<void> selectTeam(TeamData teamData) async{
    emit(LiveScoreSelectTeam(teamData));
  }
}
