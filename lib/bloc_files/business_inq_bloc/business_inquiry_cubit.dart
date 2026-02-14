import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/all_repo/business_inquiry_repo.dart';

part 'business_inquiry_state.dart';

class BusinessInquiryCubit extends Cubit<BusinessInquiryState> {
  final BusinessInquiryRepo businessInquiryRepo;
  BusinessInquiryCubit(this.businessInquiryRepo) : super(BusinessInquiryInitial());

  Future<void> sendInquiry(Map<String,dynamic> formData) async{
    try{
      emit(BusinessInquiryLoading());
      CommonModel commonModel=await businessInquiryRepo.sendBusinessInquiry(formData);
      if(commonModel.status==ApiConstant.sucess1 || commonModel.status==ApiConstant.sucess2){
        emit(BusinessInquirySendSucess(commonModel));
      }else{
        emit(BusinessInquiryError(commonModel.message??''));
      }
    }catch(e){
      emit(BusinessInquiryError(StringConstant.internalServerError));
    }
  }
}
