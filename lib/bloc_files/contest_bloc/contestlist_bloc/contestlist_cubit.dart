import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/private_contest_prizepool_model.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';

part 'contestlist_state.dart';

class ContestlistCubit extends Cubit<ContestlistState> {
  final ContestListRepo contestListRepo;
  ContestlistCubit(this.contestListRepo) : super(ContestlistInitial());
  //initial state function to get ContestlistApiCalling state
  Future<void> initialApiCall() async {
    emit(ContestlistApiCalling());
  }
  //contest filter
  Future<void> contestSorting(String type,ContestModel contestModel,bool ascDesc) async{
    if(type==StringConstant.entry){
      if(ascDesc) {
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) =>
              double.parse(a.entryFee ?? '0').compareTo(
                  double.parse(b.entryFee ?? '0')));
        });
      }else{
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) =>
              double.parse(b.entryFee ?? '0').compareTo(
                  double.parse(a.entryFee ?? '0')));
        });
      }
    }
    else if(type==StringConstant.spots){
      if(ascDesc) {
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) => a.spotsLeft.compareTo(b.spotsLeft));

        });
      }else{
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) => b.spotsLeft.compareTo(a.spotsLeft));
        });
      }
    }
    else if(type==StringConstant.prizePool){
      if(ascDesc) {
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) =>
              (a.totalWinnigAmount ?? 0).compareTo(
                  b.totalWinnigAmount ?? 0));
        });
      }else{
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) =>
              (b.totalWinnigAmount ?? 0).compareTo(
                  a.totalWinnigAmount ?? 0));
        });
      }
    }
    else if(type==StringConstant.winners){
      if(ascDesc) {
        contestModel.data?.forEach((c){
          c.data?.sort((a, b) =>
              double.parse(a.winnersPercentage ?? '0').compareTo(
                  double.parse(b.winnersPercentage ?? '0')));
        });

      }else{
        contestModel.data?.forEach((c) {
          c.data?.sort((a, b) =>
              double.parse(b.winnersPercentage ?? '0').compareTo(
                  double.parse(a.winnersPercentage ?? '0')));
        });
      }
    }
    emit(ContestlistFilter(contestModel));
  }
  //get api function of getContest and manage in various states
  Future<void> getContest(String matchId,Map<String, dynamic> formData) async {
    try {
      emit(ContestlistLoading());
      ContestModel contestModel = await contestListRepo.getContestApi(matchId,formData);
      if(contestModel.status==ApiConstant.sucess1 || contestModel.status==ApiConstant.sucess2){
        checkTeamList(contestModel,matchId);
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of getContestById and manage in various states
  Future<void> getContestById(String contestId,String matchId,String? contestCode) async {
    try {
      emit(ContestlistLoading());
      ContestModel contestModel=ContestModel();
      if(contestCode == null){
        contestModel = await contestListRepo.getContestByIdApi(contestId);
      }else{
         contestModel=await contestListRepo.privateContestFetch(contestCode, matchId);
         if(contestModel.status != ApiConstant.sucess2 || contestModel.status != ApiConstant.sucess1){
           contestModel = await contestListRepo.getContestByIdApi(contestId);
         }
      }
      if(contestModel.status==ApiConstant.sucess1 || contestModel.status==ApiConstant.sucess2){
        checkTeamList(contestModel,matchId);
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of checkTeamList and manage in various states
  Future<void> checkTeamList(ContestModel contestModel,String matchId) async {
    try {
      MyTeamRepo myteamRepo = MyTeamRepo();
      emit(ContestlistLoading());
      TeamModel teamModel = await myteamRepo.getJoinedTeam(matchId);
      if(teamModel.status==ApiConstant.sucess1 || teamModel.status==ApiConstant.sucess2) {
        emit(ContestlistSucess(contestModel, teamModel));
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of joinContest and manage in various states
  Future<void> joinContest(List<String> teamId,String contestId,String entryfee,String matchId,String applyDiscount) async {
    try {
      CreateTeamRepo createTeamRepo = CreateTeamRepo();
      emit(ContestlistLoading());
      Map<String, dynamic> teamIdList={"teamIds":teamId,"entryfee":entryfee,"matchId":matchId,"bonusUsed":applyDiscount};
      CommonModel commonModel = await createTeamRepo.joinContest(contestId,teamIdList);
      MySubscribeContestModel mySubscribeContestModel=await contestListRepo.getJoinedContestList(matchId);
      joinedContestCount=mySubscribeContestModel.data?.length??0;
      if(commonModel.status==ApiConstant.sucess2 || commonModel.status==ApiConstant.sucess1){
        emit(ContestListJoinContestSucess(commonModel));
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of getPrivateContestPricePool and manage in various states
  Future<void> getPrivateContestPricePool(String matchId,String entryFee,String spots) async{
    try{
      emit(ContestlistLoading());
      Map<String,dynamic> formData={"entryFee":entryFee,"matchId":matchId,"maxParticipants":spots};
      PrivateContestPrizePoolModel data=await contestListRepo.privateContestPricePool(formData);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        emit(ContestPrizePoolSucess(data));
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    }catch(e){
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of createPrivateContest and manage in various states
  Future<void> createPrivateContest(String matchId,String entryFee,String spots,String winnerCount,String contestType) async{
    try{
      emit(ContestlistLoading());
      Map<String,dynamic> formData={"entryFee":entryFee,"matchId":matchId,"maxParticipants":spots,"numWinners":winnerCount,"entryType":contestType};
      ContestModel data=await contestListRepo.createPrivateContest(formData);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        emit(ContestlistSucess(data, TeamModel()));
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    }catch(e){
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of getPrivateContest and manage in various states
  Future<void> getPrivateContest(String code,String matchId) async{
    try{
      emit(ContestlistLoading());
      ContestModel data=await contestListRepo.privateContestFetch(code, matchId);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        emit(ContestlistSucess(data,TeamModel()));
      }else{
        emit(ContestlistFailure(data.message??''));
      }
    }catch(e){
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of notifyContestChallenge and manage in various states
  Future<void> notifyContestChallenge(String code,String userId) async{
    try{
      emit(ContestlistLoading());
      CommonModel data=await contestListRepo.userNotifyContestChallenge(code, userId);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        emit(ContestChallengeNotifySucess());
      }else{
        emit(ContestlistFailure(data.message??''));
      }
    }catch(e){
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of notifyGroupContestChallenge and manage in various states
  Future<void> notifyGroupContestChallenge(String code,String groupChatId) async{
    try{
      emit(ContestlistLoading());
      CommonModel data=await contestListRepo.userNotifyContestGroupChallenge(code, groupChatId);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        emit(ContestChallengeNotifySucess());
      }else{
        emit(ContestlistFailure(data.message??''));
      }
    }catch(e){
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get Match Details By id
  Future<void> getMatchById(String matchId) async {
    try {
      emit(ContestlistLoading());
      UpcomingMatchData upcomingMatchData = await contestListRepo.getMatchDetailsByIdApi(matchId);
      if(upcomingMatchData.matchId?.isNotEmpty??false){
        //checkTeamList(contestModel,matchId);
        if(!isClosed)emit(ContestMatchDetailsGetSucessState(upcomingMatchData));
      }else{
        emit(ContestlistFailure(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ContestlistFailure(StringConstant.internalServerError));
    }
  }
  //get api function of notifyGroupContestChallenge and manage in various states
  Future<String> calculateDiscount(String contestId) async{
    try{
      CommonModel data=await contestListRepo.calculateDiscountBonus(contestId);
      if(data.status==ApiConstant.sucess1 || data.status ==ApiConstant.sucess2){
        return data.balance.toString();
      }else{
        return '0';
      }
    }catch(e){
      return '0';
    }
  }
}
