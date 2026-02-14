import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/main.dart';
part 'create_team_state.dart';

class CreateTeamCubit extends Cubit<CreateTeamState> {
  final CreateTeamRepo createTeamRepo;
  CreateTeamCubit(this.createTeamRepo) : super(CreateTeamInitial());
  //initial state function to get CreateTeamApiCall state
  Future<void> callAPI() async {
    emit(CreateTeamApiCall());
  }
  //get api function of getMatchPlayers and manage in various states
  Future<void> getMatchPlayers(String matchId) async {
    try {
      emit(CreateTeamApiLoading());
      PlayerModel playerModel = await createTeamRepo.getMatchPlayers(matchId);
      if (playerModel.status == 200 || playerModel.status == 201) {
        List<Players> allPlayers = [];
        List<Players> wkList = [];
        List<Players> allRounderList = [];
        List<Players> batsmanList = [];
        List<Players> bowlingList = [];
        List<Players> benchAllPlayers = [];
        List<Players> benchWkList = [];
        List<Players> benchAllRounderList = [];
        List<Players> benchBatsmanList = [];
        List<Players> benchBowlingList = [];
        List<Players> unAnnouncedWkList = [];
        List<Players> unAnnouncedAllRounderList = [];
        List<Players> unAnnouncedBatsmanList = [];
        List<Players> unAnnouncedBowlingList = [];

        if (playerModel.data?[0].isLinuUpDeclare ?? false) {
          List<Players> totalPlayers = [];
          List<Players> totalAnnouncePlayers = [];
          List<Players> totalUnAnnouncePlayers = [];
          playerModel.data?.forEach((data) {
            totalPlayers.addAll(data.players ?? []);
          });
          playerModel.data?.forEach((data) {
            allPlayers.addAll(data.lineUpPlayers?.playing ?? []);
          });
          playerModel.data?.forEach((data) {
            benchAllPlayers.addAll(data.lineUpPlayers?.bench ?? []);
          });
          totalAnnouncePlayers.addAll(allPlayers);
          totalAnnouncePlayers.addAll(benchAllPlayers);
          totalUnAnnouncePlayers = totalPlayers.where((player) {
            return !totalAnnouncePlayers
                .any((select) => select.playerId == player.playerId);
          }).toList();
          //sport wise totalUnAnnouncePlayers condition
          for (var player in totalUnAnnouncePlayers) {
            if(initialTab==0){
              switch (player.role) {
                case StringConstant.wkRole:
                  unAnnouncedWkList.add(player);
                  break;
                case StringConstant.allRole:
                  unAnnouncedAllRounderList.add(player);
                  break;
                case StringConstant.batRole:
                  unAnnouncedBatsmanList.add(player);
                  break;
                case StringConstant.bowlRole:
                  unAnnouncedBowlingList.add(player);
                  break;
                default:
                  unAnnouncedAllRounderList.add(player);
              }
            }else if(initialTab==1){
              switch (player.role) {
                case StringConstant.gkRole:
                  unAnnouncedWkList.add(player);
                  break;
                case StringConstant.midRole:
                  unAnnouncedAllRounderList.add(player);
                  break;
                case StringConstant.forRole:
                  unAnnouncedBatsmanList.add(player);
                  break;
                case StringConstant.defRole:
                  unAnnouncedBowlingList.add(player);
                  break;
                default:
                  unAnnouncedAllRounderList.add(player);
              }
            }else if(initialTab==2){
              switch (player.role) {
                case StringConstant.guardRole:
                  unAnnouncedWkList.add(player);
                  break;
                case StringConstant.forRole:
                  unAnnouncedAllRounderList.add(player);
                  break;
                case StringConstant.centerRole:
                  unAnnouncedBatsmanList.add(player);
                  break;
                default:unAnnouncedAllRounderList.add(player);
              }
            }else if(initialTab==3){
              switch (player.role) {
                case StringConstant.oFRole1:
                case StringConstant.oFRole2:
                case StringConstant.oFRole3:
                case StringConstant.oFRole4:
                unAnnouncedWkList.add(player);
                  break;
                case StringConstant.pRole:
                  unAnnouncedAllRounderList.add(player);
                  break;
                case StringConstant.iFRole1:
                case StringConstant.iFRole2:
                case StringConstant.iFRole3:
                case StringConstant.iFRole4:
                unAnnouncedBatsmanList.add(player);
                  break;
                case StringConstant.cRole:
                  unAnnouncedBowlingList.add(player);
                  break;
                default:
                  unAnnouncedBatsmanList.add(player);
              }
            }else if(initialTab==4){
              switch (player.role) {
                case StringConstant.defenderRole1:
                case StringConstant.defenderRole2:
                case StringConstant.defenderRole3:
                case StringConstant.defenderRole4:
                case StringConstant.defenderRole5:
                  unAnnouncedWkList.add(player);
                  break;
                case StringConstant.allRounderRole:
                  unAnnouncedAllRounderList.add(player);
                  break;
                case StringConstant.riderRole:
                unAnnouncedBatsmanList.add(player);
                  break;
                default:
                  unAnnouncedAllRounderList.add(player);
              }
            }
          }

          for (var player in allPlayers) {
            if(initialTab==0) {
              switch (player.role) {
                case StringConstant.wkRole:
                  wkList.add(player);
                  break;
                case StringConstant.allRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.batRole:
                  batsmanList.add(player);
                  break;
                case StringConstant.bowlRole:
                  bowlingList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }else if(initialTab==1){
              switch (player.role) {
                case StringConstant.gkRole:
                  wkList.add(player);
                  break;
                case StringConstant.midRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.forRole:
                  batsmanList.add(player);
                  break;
                case StringConstant.defRole:
                  bowlingList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            } else if(initialTab==2){
              switch (player.role) {
                case StringConstant.guardRole:
                  wkList.add(player);
                  break;
                case StringConstant.forRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.centerRole:
                  batsmanList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }else if(initialTab==3){
              switch (player.role) {
                case StringConstant.oFRole1:
                case StringConstant.oFRole2:
                case StringConstant.oFRole3:
                case StringConstant.oFRole4:
                  wkList.add(player);
                  break;
                case StringConstant.pRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.iFRole1:
                case StringConstant.iFRole2:
                case StringConstant.iFRole3:
                case StringConstant.iFRole4:
                  batsmanList.add(player);
                  break;
                case StringConstant.cRole:
                  bowlingList.add(player);
                  break;
                default:
                  batsmanList.add(player);
              }
            }else if(initialTab==4){
              switch (player.role) {
                case StringConstant.defenderRole1:
                case StringConstant.defenderRole2:
                case StringConstant.defenderRole3:
                case StringConstant.defenderRole4:
                case StringConstant.defenderRole5:
                  wkList.add(player);
                  break;
                case StringConstant.allRounderRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.riderRole:
                  batsmanList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }
          }
            //sport wise all bench player condition
          for (var player in benchAllPlayers) {
            if(initialTab==0){
              switch (player.role) {
                case StringConstant.wkRole:
                  benchWkList.add(player);
                  break;
                case StringConstant.allRole:
                  benchAllRounderList.add(player);
                  break;
                case StringConstant.batRole:
                  benchBatsmanList.add(player);
                  break;
                case StringConstant.bowlRole:
                  benchBowlingList.add(player);
                  break;
                default:
                  benchAllRounderList.add(player);
              }
            }else if(initialTab==1){
              switch (player.role) {
                case StringConstant.gkRole:
                  benchWkList.add(player);
                  break;
                case StringConstant.midRole:
                  benchAllRounderList.add(player);
                  break;
                case StringConstant.forRole:
                  benchBatsmanList.add(player);
                  break;
                case StringConstant.defRole:
                  benchBowlingList.add(player);
                  break;
                default:
                  benchAllRounderList.add(player);
              }
            }else if(initialTab==2){
              switch (player.role) {
                case StringConstant.guardRole:
                  benchWkList.add(player);
                  break;
                case StringConstant.forRole:
                  benchAllRounderList.add(player);
                  break;
                case StringConstant.centerRole:
                  benchBatsmanList.add(player);
                  break;
                default:
                  benchAllRounderList.add(player);
              }
            } else if(initialTab==3){
              switch (player.role) {
                case StringConstant.oFRole1:
                case StringConstant.oFRole2:
                case StringConstant.oFRole3:
                case StringConstant.oFRole4:
                  benchWkList.add(player);
                  break;
                case StringConstant.pRole:
                  benchAllRounderList.add(player);
                  break;
                case StringConstant.iFRole1:
                case StringConstant.iFRole2:
                case StringConstant.iFRole3:
                case StringConstant.iFRole4:
                  benchBatsmanList.add(player);
                  break;
                case StringConstant.cRole:
                  benchBowlingList.add(player);
                  break;
                default:
                  benchBatsmanList.add(player);
              }
            }else if(initialTab==4){
              switch (player.role) {
                case StringConstant.defenderRole1:
                case StringConstant.defenderRole2:
                case StringConstant.defenderRole3:
                case StringConstant.defenderRole4:
                case StringConstant.defenderRole5:
                  benchWkList.add(player);
                  break;
                case StringConstant.allRounderRole:
                  benchAllRounderList.add(player);
                  break;
                case StringConstant.riderRole:
                  benchBatsmanList.add(player);
                  break;
                default:
                  benchAllRounderList.add(player);
              }
            }
          }
          emit(CreateTeamApiSucess(
              playerModel,
              allRounderList,
              wkList,
              batsmanList,
              bowlingList,
              benchAllRounderList,
              benchWkList,
              benchBatsmanList,
              benchBowlingList,
              unAnnouncedAllRounderList,
              unAnnouncedWkList,
              unAnnouncedBatsmanList,
              unAnnouncedBowlingList));
        } else {
          playerModel.data?.forEach((data) {
            allPlayers.addAll(data.players ?? []);
          });
          for (var player in allPlayers) {
            if(initialTab==0){
              switch (player.role) {
                case StringConstant.wkRole:
                  wkList.add(player);
                  break;
                case StringConstant.allRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.batRole:
                  batsmanList.add(player);
                  break;
                case StringConstant.bowlRole:
                  bowlingList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }else if(initialTab==1){
              switch (player.role) {
                case StringConstant.gkRole:
                  wkList.add(player);
                  break;
                case StringConstant.midRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.forRole:
                  batsmanList.add(player);
                  break;
                case StringConstant.defRole:
                  bowlingList.add(player);
                  break;
                default:allRounderList.add(player);
              }
            }else if(initialTab==2){
              switch (player.role) {
                case StringConstant.guardRole:
                  wkList.add(player);
                  break;
                case StringConstant.forRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.centerRole:
                  batsmanList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }else if(initialTab==3){
              switch (player.role) {
                case StringConstant.oFRole1:
                case StringConstant.oFRole2:
                case StringConstant.oFRole3:
                case StringConstant.oFRole4:
                  wkList.add(player);
                  break;
                case StringConstant.pRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.iFRole1:
                case StringConstant.iFRole2:
                case StringConstant.iFRole3:
                case StringConstant.iFRole4:
                  batsmanList.add(player);
                  break;
                case StringConstant.cRole:
                  bowlingList.add(player);
                  break;
                default:
                  batsmanList.add(player);
              }
            }else if(initialTab==4){
              switch (player.role) {
                case StringConstant.defenderRole1:
                case StringConstant.defenderRole2:
                case StringConstant.defenderRole3:
                case StringConstant.defenderRole4:
                case StringConstant.defenderRole5:
                  wkList.add(player);
                  break;
                case StringConstant.allRounderRole:
                  allRounderList.add(player);
                  break;
                case StringConstant.riderRole:
                  batsmanList.add(player);
                  break;
                default:
                  allRounderList.add(player);
              }
            }

          }
          emit(CreateTeamApiSucess(
              playerModel,
              allRounderList,
              wkList,
              batsmanList,
              bowlingList,
              benchAllRounderList,
              benchWkList,
              benchBatsmanList,
              benchBowlingList,
              unAnnouncedAllRounderList,
              unAnnouncedWkList,
              unAnnouncedBatsmanList,
              unAnnouncedBowlingList));
        }
      } else {
        emit(CreateTeamApiFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(CreateTeamApiFailure(StringConstant.internalServerError));
    }
  }
  //selectCaptain update function
  Future<void> selectCaptain(String captainId) async {
    emit(CreateTeamSelectCaptain(captainId));
  }
  //selectViceCaptain update function
  Future<void> selectViceCaptain(String viceCaptainId) async {
    emit(CreateTeamSelectViceCaptain(viceCaptainId));
  }
  //get api function of createTeam and manage in various states
  Future<void> createTeam(
      Map<String, dynamic> formData, String contestId,String matchId,String entryFee) async {
    try {
      emit(CreateTeamApiLoading());
      CommonModel response = await createTeamRepo.createTeam(formData);
      if (response.status == ApiConstant.sucess1 ||
          response.status == ApiConstant.sucess2) {
        if (contestId.isEmpty) {
          emit(CreateTeamNavigate(response,const []));
        } else {
          emit(CreateTeamNavigate(response,['${response.id}']));
        }
      } else {
        emit(CreateTeamApiFailure(response.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(CreateTeamApiFailure(StringConstant.internalServerError));
    }
  }
    //add player update function
  Future<void> addPlayer(Players player) async {
    emit(CreateTeamAddPlayer(player));
  }
  //remove player update function
  Future<void> removePlayer(Players player) async {
    emit(CreateTeamRemovePlayer(player));
  }
  //get api function of getTeamUsingId and manage in various states
  Future<void> getTeamUsingId(
    String teamId,
  ) async {
    try {
      emit(CreateTeamApiLoading());
      TeamModel response = await createTeamRepo.getSelectedTeamPlayers(teamId);
      int wkCount = 0, allRoundCount = 0, batterCount = 0, bowlerCount = 0;
      if (response.status == ApiConstant.sucess1 ||
          response.status == ApiConstant.sucess2) {
        //sport wise tab name given condition
        for (var player in response.data?.first.players ?? []) {
          if(initialTab==0){
            switch (player.role) {
              case StringConstant.wkRole:
                wkCount = wkCount + 1;
                break;
              case StringConstant.allRole:
                allRoundCount = allRoundCount + 1;
                break;
              case StringConstant.batRole:
                batterCount = batterCount + 1;
                break;
              case StringConstant.bowlRole:
                bowlerCount = bowlerCount + 1;
                break;
              default:
                allRoundCount = allRoundCount + 1;
            }
          } else if(initialTab==1){
            switch (player.role) {
              case StringConstant.gkRole:
                wkCount = wkCount + 1;
                break;
              case StringConstant.midRole:
                allRoundCount = allRoundCount + 1;
                break;
              case StringConstant.forRole:
                batterCount = batterCount + 1;
                break;
              case StringConstant.defRole:
                bowlerCount = bowlerCount + 1;
                break;
              default:
                allRoundCount = allRoundCount + 1;
            }
          }else if(initialTab==2){
            switch (player.role) {
              case StringConstant.guardRole:
                wkCount = wkCount + 1;
                break;
              case StringConstant.forRole:
                allRoundCount = allRoundCount + 1;
                break;
              case StringConstant.centerRole:
                batterCount = batterCount + 1;
                break;
              default:
                allRoundCount = allRoundCount + 1;
            }
          }else if(initialTab==3){
            switch (player.role) {
              case StringConstant.oFRole1:
              case StringConstant.oFRole2:
              case StringConstant.oFRole3:
              case StringConstant.oFRole4:
              wkCount = wkCount + 1;
                break;
              case StringConstant.pRole:
                allRoundCount = allRoundCount + 1;
                break;
              case StringConstant.iFRole1:
              case StringConstant.iFRole2:
              case StringConstant.iFRole3:
              case StringConstant.iFRole4:
                batterCount = batterCount + 1;
                break;
              case StringConstant.cRole:
                bowlerCount = bowlerCount + 1;
                break;
              default:
                batterCount = batterCount + 1;
            }
          }else if(initialTab==4){
            switch (player.role) {
              case StringConstant.defenderRole1:
              case StringConstant.defenderRole2:
              case StringConstant.defenderRole3:
              case StringConstant.defenderRole4:
              case StringConstant.defenderRole5:
              wkCount = wkCount + 1;
                break;
              case StringConstant.allRounderRole:
                allRoundCount = allRoundCount + 1;
                break;
              case StringConstant.riderRole:
                batterCount = batterCount + 1;
                break;
              default:
                allRoundCount = allRoundCount + 1;
            }
          }
        }
        emit(CreateTeamGetTeam(
            response, wkCount, allRoundCount, bowlerCount, batterCount));
      } else {
        emit(CreateTeamApiFailure(response.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(CreateTeamApiFailure(StringConstant.internalServerError));
    }
  }
  //get api function of updateTeam and manage in various states
  Future<void> updateTeam(Map<String, dynamic> formData, String teamId) async {
    try {
      emit(CreateTeamApiLoading());
      CommonModel response = await createTeamRepo.updateTeam(formData, teamId);
      if (response.status == ApiConstant.sucess1 ||
          response.status == ApiConstant.sucess2) {
        emit(CreateTeamNavigate(response,const []));
      } else {
        emit(CreateTeamApiFailure(response.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(CreateTeamApiFailure(StringConstant.internalServerError));
    }
  }
  //get api function of getTeamUsingId and manage in various states
  Future<void> getTeamDetailsId(
      String teamId,
      ) async {
    try {
      emit(CreateTeamApiLoading());
      TeamPreviewDetailsModel response = await createTeamRepo.getTeamDetails(teamId);

      if (response.status == ApiConstant.sucess1 ||
          response.status == ApiConstant.sucess2) {
        int sport=(response.data?.match?.sportId??1)-1;

        List<Players> wkList = [];
        List<Players> allRounderList = [];
        List<Players> batsmanList = [];
        List<Players> bowlingList = [];
        int team1PlayerCount = 0;
        int team2PlayerCount = 0;
        double creditCount=100;
        UpcomingMatchData upcomingMatchData=response.data?.match??UpcomingMatchData();
        bool isPathMatchTeam=calculateTimeUntilMatchStart(int.parse(upcomingMatchData.startDate??'0'))=='Complete'?true:false;
        for (var player in response.data?.team?.players??[]) {
          double playerCredit=double.parse(player.credits.toString());
          if(sport==0){
            switch (player.role) {
              case StringConstant.wkRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  team1PlayerCount++;
                  creditCount=creditCount-playerCredit;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  team2PlayerCount++;
                  creditCount=creditCount-playerCredit;
                }
                wkList.add(player);
                break;
              case StringConstant.allRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
                break;
              case StringConstant.batRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
                break;
              case StringConstant.bowlRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                bowlingList.add(player);
                break;
              default:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
            }
          }
          else if(sport==1){
            switch (player.role) {
              case StringConstant.gkRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  team1PlayerCount++;
                  creditCount=creditCount-playerCredit;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  team2PlayerCount++;
                  creditCount=creditCount-playerCredit;
                }
                wkList.add(player);
                break;
              case StringConstant.midRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
                break;
              case StringConstant.forRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
                break;
              case StringConstant.defRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                bowlingList.add(player);
                break;
              default:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
            }
          }
          else if(sport==2){
            switch (player.role) {
              case StringConstant.guardRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  team1PlayerCount++;
                  creditCount=creditCount-playerCredit;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  team2PlayerCount++;
                  creditCount=creditCount-playerCredit;
                }
                wkList.add(player);
                break;
              case StringConstant.forRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
                break;
              case StringConstant.centerRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
                break;
              default:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
            }
          }
          else  if(sport==3){
            switch (player.role) {
              case StringConstant.oFRole1:
              case StringConstant.oFRole2:
              case StringConstant.oFRole3:
              case StringConstant.oFRole4:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  team1PlayerCount++;
                  creditCount=creditCount-playerCredit;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  team2PlayerCount++;
                  creditCount=creditCount-playerCredit;
                }
                wkList.add(player);
                break;
              case StringConstant.pRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
                break;
              case StringConstant.iFRole1:
              case StringConstant.iFRole2:
              case StringConstant.iFRole3:
              case StringConstant.iFRole4:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
                break;
              case StringConstant.cRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                bowlingList.add(player);
                break;
              default:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
            }
          }
          else  if(sport==4){
            switch (player.role) {
              case StringConstant.defenderRole1:
              case StringConstant.defenderRole2:
              case StringConstant.defenderRole3:
              case StringConstant.defenderRole4:
              case StringConstant.defenderRole5:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  team1PlayerCount++;
                  creditCount=creditCount-playerCredit;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  team2PlayerCount++;
                  creditCount=creditCount-playerCredit;
                }
                wkList.add(player);
                break;
              case StringConstant.allRounderRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
                break;
              case StringConstant.riderRole:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                batsmanList.add(player);
                break;
              default:
                if (player.teamId ==
                    upcomingMatchData.team1?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team1PlayerCount++;
                } else if (player.teamId ==
                    upcomingMatchData.team2?.teamId
                        .toString()) {
                  creditCount=creditCount-playerCredit;
                  team2PlayerCount++;
                }
                allRounderList.add(player);
            }
          }
        }
        emit(TeamPreviewGetSucessState(response,team1PlayerCount,team2PlayerCount,sport,isPathMatchTeam,allRounderList,batsmanList,bowlingList,creditCount,wkList,));
      } else {
        emit(CreateTeamApiFailure(response.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(CreateTeamApiFailure(StringConstant.internalServerError));
    }
  }
}
