import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/all_repo/referal_repo.dart';
part 'referal_state.dart';

class ReferalCubit extends Cubit<ReferalState> {
  final ReferalRepo referalRepo;
  ReferalCubit(this.referalRepo) : super(ReferalInitial());
  //initial state function to get ReferalAPI state
  api(){
    emit(ReferalAPI());
  }
  //get getReferalCode api function and manage in various states
  Future<void> getReferalCode() async {
    try {
      emit(ReferalLoading());
      final data = await referalRepo.referalCode();
      if (data.status == 200 || data.status == 201) {
        emit(ReferalLoaded(data));
      }
      else {
        emit(ReferalError(StringConstant.addSomeAmount ));
      }
    } catch (e) {
      emit(ReferalErrorCatch(StringConstant.internalServerError));
    }
  }
  //get getReferalDetails api function and manage in various states
  Future<void> getReferalDetails() async {
    try {
      emit(ReferalLoading());
      final data = await referalRepo.referalDetails();
      if (data.status == 200 || data.status == 201) {
        emit(ReferalDetailLoaded(data));
      }
      else {
        emit(ReferalError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(ReferalErrorCatch(StringConstant.internalServerError));
    }
  }
}
