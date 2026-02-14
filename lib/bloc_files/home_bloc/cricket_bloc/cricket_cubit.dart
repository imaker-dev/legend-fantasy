import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/all_repo/cricket_repo.dart';
import 'package:fantasy_app/all_repo/notification_repo.dart';

part 'cricket_state.dart';
class CricketCubit extends Cubit<CricketState> {
  CricketCubit() : super(CricketInitial());

  final CricketRepo cricketRepo = CricketRepo();
  final NotificationRepo notificationRepo = NotificationRepo();
  JoinedMatchModel? joinedMatchModel;

  //final bool _isClosed = false;

    //initial state function to get CricketInitialApiCalling state
  Future<void> initialApiCall() async {
    if(await checkInternetConnection()){
      emit(CricketInitialApiCalling());
    }else{
      emit(CricketNoInternetConnection());
    }
  }
  final cacheManager = CacheManagerLocalData();
  String cacheKeyUpcoming="";
  String cacheKeyJoinedMatches="";
  String cacheKeyFeaturedMatches="";

  Future<void> getUpcomingMatches(
      Map<String, dynamic> formData,
      Map<String, dynamic> sportFormData,
      int sportId) async {
    try {
      emit(CricketLoading());
      cacheKeyUpcoming = "upcoming_matches_$sportId";
      cacheKeyJoinedMatches = "joined_matches_$sportId";
      cacheKeyFeaturedMatches = "featured_matches_$sportId";
      // Check if cache exists AND is still valid
        if (cacheManager.isValid(cacheKeyUpcoming, 5)) {
          final joinedMatches = cacheManager.getData(cacheKeyJoinedMatches) ?? JoinedMatchModel();
          final featuredMatches = cacheManager.getData(cacheKeyFeaturedMatches) ?? UpcomingMatchModel();
          emit(CricketGetUpcomingMatchSucess(
              cacheManager.getData(cacheKeyUpcoming),  joinedMatches, featuredMatches));
          return;
        }
      // if (kDebugMode) {
      //   print("Cache expired or not found, making API call...");
      // }
      // API Call
      UpcomingMatchModel upcomingMatchData = await cricketRepo.fetchUpcomingMatches(sportFormData);
      cacheManager.storeData(cacheKeyUpcoming, upcomingMatchData);

     await getJoinedMatches(formData, upcomingMatchData, sportId);
    } catch (e) {
      emit(CricketError(StringConstant.internalServerError));
    }
  }

    //get api function of getMoreUpcomingMatches and manage in various states - removed loading state
  Future<void> getMoreUpcomingMatches(Map<String,dynamic> formData,Map<String,dynamic> sportFormData,JoinedMatchModel joinedMatchModel) async {
    try {
      UpcomingMatchModel matchData = await cricketRepo.fetchUpcomingMatches(sportFormData);
      int matchLength=matchData.data?.length??0;
      if(matchLength > 0){
        emit(CricketGetUpcomingMatchSucess(matchData,joinedMatchModel,UpcomingMatchModel()));
      }
    } catch (e) {
      emit(CricketError(StringConstant.internalServerError));
    }
  }
  // Fetch Joined Matches with caching
  Future<void> getJoinedMatches(Map<String, dynamic> formData, UpcomingMatchModel matchData, int sportId) async {
    try {
      joinedMatchModel = await cricketRepo.fetchJoinedUpcomingMatches(formData);
      cacheManager.storeData(cacheKeyJoinedMatches, joinedMatchModel);
      getFeaturedMatches(matchData, joinedMatchModel ??JoinedMatchModel(), sportId);
    } catch (e) {
      if (isClosed) return;
      emit(CricketError(StringConstant.internalServerError));
    }
  }
    //get api function of getJoinedMatches and manage in various states
  Future<void> getJoinedMoreMatches(Map<String,dynamic> formData,) async {
    try {
       joinedMatchModel = await cricketRepo.fetchJoinedUpcomingMatches(formData);
      if (isClosed) return;
       emit(CricketGetUpcomingMatchSucess(UpcomingMatchModel(),joinedMatchModel??JoinedMatchModel(),UpcomingMatchModel()));
    } catch (e) {
      if (isClosed) return;
      emit(CricketError(StringConstant.internalServerError));
    }
  }
  // Fetch Featured Matches with caching
  Future<void> getFeaturedMatches(UpcomingMatchModel matchData, JoinedMatchModel joinedMatchModel, int sportId) async {
    try {
      Map<String, int> formData = {"sportId": sportId};
      UpcomingMatchModel featuredMatchData = await cricketRepo.fetchFeaturedUpcomingMatches(formData);
      cacheManager.storeData(cacheKeyFeaturedMatches, featuredMatchData);
      emit(CricketGetUpcomingMatchSucess(matchData, joinedMatchModel, featuredMatchData));
    } catch (e) {
      if (isClosed)return;
      emit(CricketError(StringConstant.internalServerError));
    }
  }
  //get api function of notificationReminder and manage in various states
  Future<void> notificationReminder(BuildContext context,Map<String, dynamic> formData, dynamic page,dynamic sportId) async {
    try {
      var data = await notificationRepo.notificationActiveReminder(formData);
      if (data.status == 200 || data.status == 201) {
        if(sportId==StringConstant.cricketSportId){
       getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.cricketSportId},{"sportId":StringConstant.cricketSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
        }else if(sportId == StringConstant.footballSportId){
       getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.footballSportId},{"sportId":StringConstant.footballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
        }else if(sportId== StringConstant.basketballSportId){
         getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.basketballSportId},{"sportId":StringConstant.basketballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
        }else if(sportId== StringConstant.baseballSportId){
         getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.baseballSportId},{"sportId":StringConstant.baseballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
        }
        emit(NotificationLoaded(data));
      }
      else {
        emit(CricketError(StringConstant.internalServerError));
      }
    } catch (e) {
      emit(NotificationCatchError(e.toString()));
    }
  }
}


//
// class CricketCubit extends Cubit<CricketState> {
//   CricketCubit() : super(CricketInitial());
//   bool _isClosed = false;
//   CricketRepo cricketRepo=CricketRepo();
//   NotificationRepo notificationRepo=NotificationRepo();
//   JoinedMatchModel? joinedMatchModel;
//   @override
//   Future<void> close() {
//     _isClosed = true;
//     return super.close();
//   }
//   //initial state function to get CricketInitialApiCalling state
//   Future<void> initialApiCall() async {
//     if(await checkInternetConnection()){
//       emit(CricketInitialApiCalling());
//     }else{
//       emit(CricketNoInternetConnection());
//     }
//   }
//   //get api function of getUpcomingMatches and manage in various states
//   Future<void> getUpcomingMatches(Map<String,dynamic> formData,Map<String,dynamic> sportFormData,int sportId) async {
//     try {
//       emit(CricketLoading());
//       UpcomingMatchModel matchData = await cricketRepo.fetchUpcomingMatches(sportFormData);
//       getJoinedMatches(formData,matchData,sportId);
//     } catch (e) {
//       if (_isClosed) return;
//       emit(CricketError(StringConstant.internalServerError));
//     }
//   }
//   //get api function of getMoreUpcomingMatches and manage in various states - removed loading state
//   Future<void> getMoreUpcomingMatches(Map<String,dynamic> formData,Map<String,dynamic> sportFormData,JoinedMatchModel joinedMatchModel) async {
//     try {
//       UpcomingMatchModel matchData = await cricketRepo.fetchUpcomingMatches(sportFormData);
//       int matchLength=matchData.data?.length??0;
//       if(matchLength > 0){
//         emit(CricketGetUpcomingMatchSucess(matchData,joinedMatchModel,UpcomingMatchModel()));
//       }
//     } catch (e) {
//       emit(CricketError(StringConstant.internalServerError));
//     }
//   }
//   //get api function of getJoinedMatches and manage in various states
//   Future<void> getJoinedMatches(Map<String,dynamic> formData,UpcomingMatchModel matchData,int sportId) async {
//     try {
//        joinedMatchModel = await cricketRepo.fetchJoinedUpcomingMatches(formData);
//       if (_isClosed) return;
//        getFeaturedMatches( matchData,joinedMatchModel??JoinedMatchModel(), sportId);
//     } catch (e) {
//       if (_isClosed) return;
//       emit(CricketError(StringConstant.internalServerError));
//     }
//   }
//   //get api function of getJoinedMatches and manage in various states
//   Future<void> getJoinedMoreMatches(Map<String,dynamic> formData,) async {
//     try {
//        joinedMatchModel = await cricketRepo.fetchJoinedUpcomingMatches(formData);
//       if (_isClosed) return;
//        emit(CricketGetUpcomingMatchSucess(UpcomingMatchModel(),joinedMatchModel??JoinedMatchModel(),UpcomingMatchModel()));
//     } catch (e) {
//       if (_isClosed) return;
//       emit(CricketError(StringConstant.internalServerError));
//     }
//   }
//   //get api function of getFeaturedMatches and manage in various states
//   Future<void> getFeaturedMatches( UpcomingMatchModel matchData,JoinedMatchModel joinedMatchModel,int sportId) async {
//     try {
//       Map<String,int> formData={"sportId":sportId};
//       UpcomingMatchModel upcomingMatchModel = await cricketRepo.fetchFeaturedUpcomingMatches(formData);
//       if (_isClosed) return;
//       emit(CricketGetUpcomingMatchSucess(matchData,joinedMatchModel,upcomingMatchModel));
//     } catch (e) {
//       if (_isClosed) return;
//       emit(CricketError(StringConstant.internalServerError));
//     }
//   }
//   //get api function of notificationReminder and manage in various states
//   Future<void> notificationReminder(BuildContext context,Map<String, dynamic> formData, dynamic page,dynamic sportId) async {
//     try {
//       var data = await notificationRepo.notificationActiveReminder(formData);
//       if (data.status == 200 || data.status == 201) {
//         if(sportId==StringConstant.cricketSportId){
//        getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.cricketSportId},{"sportId":StringConstant.cricketSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
//         }else if(sportId == StringConstant.footballSportId){
//        getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.footballSportId},{"sportId":StringConstant.footballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
//         }else if(sportId== StringConstant.basketballSportId){
//          getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.basketballSportId},{"sportId":StringConstant.basketballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
//         }else if(sportId== StringConstant.baseballSportId){
//          getMoreUpcomingMatches({"state":["Scheduled","Live","Completed","Cancelled"],"sportId":StringConstant.baseballSportId},{"sportId":StringConstant.baseballSportId,"pageSize":StringConstant.pageSize,"page":page},joinedMatchModel??JoinedMatchModel());
//         }
//         emit(NotificationLoaded(data));
//       }
//       else {
//         emit(CricketError(StringConstant.internalServerError));
//       }
//     } catch (e) {
//       emit(NotificationCatchError(e.toString()));
//     }
//   }
// }