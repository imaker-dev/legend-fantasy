part of 'business_inquiry_cubit.dart';

@immutable
sealed class BusinessInquiryState {}

final class BusinessInquiryInitial extends BusinessInquiryState {}
final class BusinessInquiryLoading extends BusinessInquiryState {}

final class BusinessInquirySendSucess extends BusinessInquiryState {
  final CommonModel commonModel;
  BusinessInquirySendSucess(this.commonModel);
}
final class BusinessInquiryError extends BusinessInquiryState {
  final String error;
  BusinessInquiryError(this.error);
}
