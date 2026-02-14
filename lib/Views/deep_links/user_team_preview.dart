import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';

//used For DeepLink Team Preview
//ignore: must_be_immutable
class UserTeamPreview extends StatelessWidget {
  final String teamId;

  UserTeamPreview({super.key, required this.teamId});

  final createTeamRepo = CreateTeamRepo();
  TeamPreviewDetailsModel? teamPreviewDetailsModel;
  List<Players> wkList = [];
  List<Players> allRounderList = [];
  List<Players> batsmanList = [];
  List<Players> bowlingList = [];
  int team1PlayerCount = 0;
  int team2PlayerCount = 0;
  double creditCount=100;
  int sportTab=0;
  bool isPastTeam=true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateTeamCubit(createTeamRepo),
      child: BlocListener<CreateTeamCubit, CreateTeamState>(
        listener: (context, state) {
          if(state is TeamPreviewGetSucessState){
            teamPreviewDetailsModel=state.teamPreviewDetailsModel;
            sportTab=state.sportTab;
            wkList=state.wkList;
            allRounderList=state.allRounderList;
            bowlingList=state.bowlingList;
            batsmanList=state.batsmanList;
            isPastTeam=state.isPastTeam;
            creditCount=state.creditCount;
            team2PlayerCount=state.team2SelectPlayerCount;
            team1PlayerCount=state.team1SelectPlayerCount;
          }
        },
        child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
          builder: (context, state) {
            if(state is CreateTeamInitial){
              context.read<CreateTeamCubit>().getTeamDetailsId(teamId);
            }
            return Scaffold(
              appBar: AppBar(
                systemOverlayStyle: SystemUiOverlayStyle.light,
                backgroundColor: mainColor,
                toolbarHeight: 0,
              ),
              body: SafeArea(
                child: (state is CreateTeamInitial || state is CreateTeamApiLoading)
                    ? showProgressBar()
                    : CreateTeamBottomSheet(
                    team1SelectPlayerCount: team1PlayerCount.toString(),
                    team2SelectPlayerCount: team2PlayerCount.toString(),
                    creditCount: creditCount.toString(),
                    contestId: '',
                    playerList: teamPreviewDetailsModel?.data?.team?.players??[],
                    upcomingMatchModel: teamPreviewDetailsModel?.data?.match??UpcomingMatchData(),
                    userName: teamPreviewDetailsModel?.data?.userName??'',
                    wkList: wkList,
                    bowlerList: bowlingList,
                    batterList: batsmanList,
                    allRoundList: allRounderList,
                    captainId: teamPreviewDetailsModel?.data?.team?.captain?.sId??'',
                    viceCaptainId: teamPreviewDetailsModel?.data?.team?.viceCaptain?.sId??'',
                    showPoints: isPastTeam,
                    teamId: teamPreviewDetailsModel?.data?.team?.sId??'',
                    backupPlayer: const [],
                    teamName: teamPreviewDetailsModel?.data?.team?.userTeamName??'',
                    totalPoints: teamPreviewDetailsModel?.data?.team?.totalPoints.toString(),
                    isForDeepLinkTeamPreview: true,
                    sportTab: sportTab),
              ),
            );
          },
        ),
      ),
    );
  }
}
