import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Views/Contest/contest_detail_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';
import 'package:fantasy_app/main.dart';

//ignore: must_be_immutable
class DeepLinkContestDetails extends StatelessWidget {
  final String contestCode;
  final String matchId;
  final String contestId;


  DeepLinkContestDetails(
      {super.key, required this.contestCode, required this.matchId, required this.contestId});

  final contestlistRepo = ContestListRepo();
  UpcomingMatchData? upcomingMatchData;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContestlistCubit(contestlistRepo),
      child: BlocListener<ContestlistCubit, ContestlistState>(
        listener: (context, state) {
          if (state is ContestMatchDetailsGetSucessState) {
            upcomingMatchData = state.upcomingMatchData;
            initialTab=(upcomingMatchData?.sportId??1)-1;
          }
        },
        child: BlocBuilder<ContestlistCubit, ContestlistState>(
          builder: (context, state) {
            if (state is ContestlistInitial) {
              context.read<ContestlistCubit>().getMatchById(
                    matchId,
                  );
            }
            return (state is ContestMatchDetailsGetSucessState)? ContestDetailView(
                contestModel: ContestData(perUserTeams: 0,sId: contestId),
                upcomingMatchModel: upcomingMatchData ?? UpcomingMatchData(),
                fromIndex: 0,
                chatId: '',
                contestCode: contestCode,
              ):showProgressBar();

          },
        ),
      ),
    );
  }
}
