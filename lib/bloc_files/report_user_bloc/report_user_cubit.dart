import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/all_repo/report_user_repo.dart';

part 'report_user_state.dart';

class ReportUserCubit extends Cubit<ReportUserState> {
  final ReportUserRepo reportUserRepo;
  ReportUserCubit(this.reportUserRepo) : super(ReportUserInitial());
  //get reportUser api function and manage in various states
  Future<void> reportUser(Map<String,dynamic> formData) async{
    try{
      emit(ReportUserLoading());
      final CommonModel res=await reportUserRepo.reportUserProfile(formData);
      if(res.status ==ApiConstant.sucess2 || res.status==ApiConstant.sucess1){
        emit(ReportUserSucess(res.message??''));
      }else{
        emit(ReportUserFailure(res.message??''));
      }
    }catch(e){
      emit(ReportUserFailure(StringConstant.internalServerError));
    }
  }
}
