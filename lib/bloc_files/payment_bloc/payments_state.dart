part of 'payments_cubit.dart';

@immutable
sealed class PaymentsState {}

final class PaymentsInitial extends PaymentsState {}

final class PaymentLoaded extends PaymentsState {
  final dynamic data;
  PaymentLoaded(this.data);
}

final class PaymentLoadedData extends PaymentsState {
  final dynamic data;
  PaymentLoadedData(this.data);
}

final class PaymentLoading extends PaymentsState {
  final bool isLoading;
  PaymentLoading(this.isLoading);
}

final class PaymentOnProcessing extends PaymentsState{}

final class PaymentError extends PaymentsState {
  final String error;
  PaymentError(this.error);
}

final class PaymentSuccess extends PaymentsState {
  PaymentSuccess();
}

final class PaymentOnQuickTap extends PaymentsState {
  final String amount;
  PaymentOnQuickTap(this.amount);
}

final class PaymentQuickTapUpdated extends PaymentsState {
  final int index;
  PaymentQuickTapUpdated(this.index);
}

final class PaymentAmountOnChange extends PaymentsState {
  final String amount;
  final TaxationModel taxationModel;
  PaymentAmountOnChange(this.amount, this.taxationModel,);
}

final class PaymentAmountDetailsExpand extends PaymentsState {
  final bool isDetailsExpand;
  PaymentAmountDetailsExpand(this.isDetailsExpand);
}

final class TransactionApi extends PaymentsState {}
final class PaymentMode extends PaymentsState {
  final dynamic data;
  PaymentMode(this.data);
}