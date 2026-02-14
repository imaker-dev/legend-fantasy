import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/payment_mode_model.dart';
import 'package:fantasy_app/Model/taxation_model.dart';
import 'package:fantasy_app/Utils/url_keys.dart';
import 'package:fantasy_app/all_repo/payment_repo.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
part 'payments_state.dart';

class PaymentsCubit extends Cubit<PaymentsState> {
  //initialization of payment repo
  final PaymentRepo paymentRepo;
  PaymentsCubit(this.paymentRepo) : super(PaymentsInitial());

  bool isLoading= true;
  String? orderId;
  dynamic balance;
  int selectedIndex = -1;
  PaymentModeModel paymentModeModel=PaymentModeModel();
  onQuickTap(String amountController, dynamic amountToAdd, int index) {
    if (selectedIndex == index) {
      // If the same index is tapped again, unselect it
      selectedIndex = -1; // Use -1 to indicate no selection
      amountController = ''; // Clear the amount
    } else {
      // If a new index is tapped, update the selected index and amount
      selectedIndex = index;
      final newAmount = amountToAdd;
      amountController = newAmount.toString();
    }
    emit(PaymentOnQuickTap(amountController));
    emit(PaymentQuickTapUpdated(selectedIndex));
  }
  //initial state function to get TransactionApi state
  api(){
    emit(TransactionApi());
  }
  //razorpay payment integration send payment detail, send transaction and get details fail, success  api function and manage in various states
  Future<void> fetchDataPayment(String amount, BuildContext context) async {
    final role = await AppPreference.getString(StringConstant.roles);
    dynamic amountINR = double.parse(amount) * 100;
    Map<String, dynamic> formDataPayment = {
      "amount": amount,
      "currency": "INR",
      "notes": {"mobileNumber": await AppPreference.getString(StringConstant.mobileNumber)},
      "receipt": await AppPreference.getString(StringConstant.userId),
    };
    try {
      emit(PaymentLoading(isLoading));
      final data = await paymentRepo.paymentOrder(formDataPayment);

      if (data.status == 200 || data.status == 201) {
        Razorpay razorpay = Razorpay();
        orderId = data.data?.order?.id;
        // print("paymentModeModel.data?.uPI ${paymentModeModel.data?.uPI}");
        // final upiPay = paymentModeModel.data?.uPI;
        // final upiPay = paymentModeModel.data?.uPI;
        // final upiPay = paymentModeModel.data?.uPI;
        // final upiPay = paymentModeModel.data?.uPI;
        //razorpay options
        //paymentKeyTest
        var options = {
          'key': role =="test"?UrlKeys.paymentKeyTest:UrlKeys.paymentKey,
          'amount': amountINR,
          'name': "FANTASY APP",
          'order_id': orderId,
          'description': 'Adding Amount',
          'retry': {'enabled': true, 'max_count': 1},
          'send_sms_hash': true,
          'method': {
            'upi': paymentModeModel.data?.uPI,
            'wallet':paymentModeModel.data?.wallet,
            'netbanking':paymentModeModel.data?.netbanking,
            'paylater':paymentModeModel.data?.payLater,
            'card':paymentModeModel.data?.cards,
          },
          'prefill': {
            'contact': await AppPreference.getString(StringConstant.mobileNumber),
            'email': await AppPreference.getString(StringConstant.emailAddress),
          },
          'external': {
            'wallets': ['amazonpay', 'phonepe','gpay', 'paytm']
          }
        };
        //razorpay payment error method
        razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) async{
          if (response.code == 2) {
            final data=await paymentRepo.sendFailedPaymentData(orderId??'');
            // if (kDebugMode) {
            //   print("data ${data.message}");
            // }
            emit(PaymentError("Payment Cancelled"));
          }else{
            final data=await paymentRepo.sendFailedPaymentData(orderId??'');
            // if (kDebugMode) {
            //   print("data ${data.message}");
            // }
            emit(PaymentError("Payment Failed"));
          }
        });
        //razorpay payment success method
        razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse response) async {
          final data = await paymentRepo.sendPaymentData(
            orderId!,
            response.paymentId.toString(),
            response.signature.toString(),
          );
          await walletBalance();
          balance = data.data?.virtualAccount?.balance;
          AppPreference.setString(StringConstant.balance, balance.toString());
          if(response.paymentId!=null){
            selectedIndex = -1;
            emit(PaymentQuickTapUpdated(selectedIndex));
            emit(PaymentSuccess());
          }
        });
        //razorpay payment external wallet selected method
        razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse response) {
          showTopSnackBar(context,"External Wallet Selected ${response.walletName.toString()}", sucessToast);
        });
        razorpay.open(options);
        emit(PaymentLoaded(data));
      } else {
        emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get walletBalance api function and manage in various states
  Future<void> walletBalance() async {
    try {
      if (!isClosed) emit(PaymentLoading(isLoading));
      final data = await paymentRepo.getBalanceWallet();
      if (data.status == 200 || data.status == 201) {
        balance = data.data?.balance; // Assign balance properly
        AppPreference.setString(StringConstant.roles, data.role);
        if (!isClosed) emit(PaymentLoadedData(data)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get depositTransaction api function and manage in various states
  Future<void> depositTransaction(dynamic page) async {
    try {
     emit(PaymentLoading(isLoading));
      final data = await paymentRepo.depositTransactionList(page, StringConstant.pageSize);
      if (data.status == 200 || data.status == 201) {
       emit(PaymentLoaded(data)); // Emit loaded data
      } else {
       emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get depositTransactionGetMore api - removed loading state
  Future<void> depositTransactionGetMore(dynamic page) async {
    try {
      final data = await paymentRepo.depositTransactionList(page, StringConstant.pageSize);
      if (data.status == 200 || data.status == 201) {
        emit(PaymentLoaded(data));  // Emit loaded data
      } else {
        emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get contestTransaction api function and manage in various states
  Future<void> contestTransaction(dynamic page) async {
    try {
      emit(PaymentLoading(isLoading));
      final data = await paymentRepo.contestTransactionList(page, StringConstant.pageSize);
      if (data.status == 200 || data.status == 201) {
        emit(PaymentLoaded(data)); // Emit loaded data
      } else {
        emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get contestTransactionGetMore api - removed loading state
  Future<void> contestTransactionGetMore(dynamic page) async {
    try {
      final data = await paymentRepo.contestTransactionList(page, StringConstant.pageSize);
      if (data.status == 200 || data.status == 201) {
        emit(PaymentLoaded(data)); // Emit loaded data
      } else {
        emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get withdrawAmount api function and manage in various states
  Future<void> withdrawAmount(Map<String,dynamic> formData) async {
    try {
      if (!isClosed) emit(PaymentLoading(isLoading));

      final data = await paymentRepo.withdrawAmount(formData);
      if (data.status == 200 || data.status == 201) {
        if (!isClosed) emit(PaymentLoadedData(data)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get withdrawAmount tax calculation api function and manage in various states
  Future<void> withdrawAmountTaxCalculation(String amount) async {
    try {
      if (!isClosed) emit(PaymentLoading(isLoading));
      final data = await paymentRepo.withdrawAmountTaxCalculation(amount);
      if (data.status == 200 || data.status == 201) {
        if (!isClosed) emit(PaymentAmountOnChange('',data)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get withdrawTransaction api function and manage in various states
  Future<void> withdrawTransaction(dynamic page) async {
    try {
      if (!isClosed) emit(PaymentLoading(isLoading));

      final data = await paymentRepo.withdrawTransaction(page);
      if (data.status == 200 || data.status == 201) {
        if (!isClosed) emit(PaymentLoadedData(data)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }
  //get withdrawTransactionGetMore api - removed loading state
  Future<void> withdrawTransactionGetMore(dynamic page) async {
    try {
      final data = await paymentRepo.withdrawTransaction(page);
      if (data.status == 200 || data.status == 201) {
        if (!isClosed) emit(PaymentLoadedData(data)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }
  Future<void> paymentMode() async {
    try {
      paymentModeModel = await paymentRepo.getPaymentMode();
      if (paymentModeModel.status == 200 || paymentModeModel.status == 201) {
        if (!isClosed) emit(PaymentMode(paymentModeModel)); // Emit loaded data
      } else {
        if (!isClosed) emit(PaymentError(paymentModeModel.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      if (!isClosed) emit(PaymentError(StringConstant.internalServerError));
    }
  }

  void paymentAmountOnChange(String amount)async{
    try{
      emit(PaymentOnProcessing());
      TaxationModel taxationModel= await paymentRepo.getPaymentAmountTaxation(amount);
      if(taxationModel.status==ApiConstant.sucess1 || taxationModel.status==ApiConstant.sucess2){
        emit(PaymentAmountOnChange(amount,taxationModel));
      }else{
        emit(PaymentError(taxationModel.message??""));
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(PaymentError(StringConstant.internalServerError));
    }
  }

  void paymentDetailsExpanded(bool isDetailsExpand)async{
    emit(PaymentAmountDetailsExpand(isDetailsExpand));
  }
}
