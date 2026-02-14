import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_transaction_model.dart';
import 'package:fantasy_app/Model/get_payment_model.dart';
import 'package:fantasy_app/Model/payment_details_model.dart';
import 'package:fantasy_app/Model/payment_mode_model.dart';
import 'package:fantasy_app/Model/taxation_model.dart';
import 'package:fantasy_app/Model/transaction_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Model/wallet_create_order_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class PaymentRepo {
  String? token;
  // create payment order api calling
  Future<WalletCreateOrderModel> paymentOrder(
      Map<String, dynamic> paymentData) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response =  await ApiServices().postRequest(
      ApiConstant.walletCreateOrder,
      paymentData, headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return WalletCreateOrderModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return WalletCreateOrderModel(message: errorMessage, status: response.statusCode);
    }
  }
  //payment api calling
  Future<PaymentDetailsModel> sendPaymentData(
      String orderId, String paymentID, String signature) async {
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
      ApiConstant.walletPayment,
      {"orderId": orderId, "paymentId": paymentID, "signature": signature},
      headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return PaymentDetailsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return PaymentDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
   //payment failed api calling
  Future<PaymentDetailsModel> sendFailedPaymentData(
    String orderId,
  ) async {
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
      ApiConstant.walletFailedPayment,
      {"orderId": orderId}, headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return PaymentDetailsModel(status: jsonResponse['status'], message: jsonResponse['message']);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return PaymentDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
 // get wallet balance api calling
  Future<GetBalanceModel> getBalanceWallet() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.walletBalance,
      headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return GetBalanceModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return GetBalanceModel(message: errorMessage, status: response.statusCode);
    }
  }
  //deposit transaction api calling
  Future<TransactionModel> depositTransactionList(
      dynamic page, dynamic limit) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          "${ApiConstant.depositTransaction}?page=$page&limit=$limit", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return TransactionModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return TransactionModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return TransactionModel(message: e.toString(), status: 0);
    }
  }
   //get all contest transaction api calling
  Future<ContestTransactionModel> contestTransactionList(
      dynamic page, dynamic limit) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          "${ApiConstant.contestTransaction}?page=$page&limit=$limit", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ContestTransactionModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ContestTransactionModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return ContestTransactionModel(message: e.toString(), status: 0);
    }
  }
   //withdraw amount api calling
  Future<VerifyDetailModel> withdrawAmount(
      Map<String, dynamic> formData) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
      ApiConstant.withdrawAmount, formData, headers,);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return VerifyDetailModel(status: jsonResponse['status'], message: jsonResponse['message'],
          data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return VerifyDetailModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }

  Future<TaxationModel> withdrawAmountTaxCalculation(
      String amount) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.withdrawAmountTaxation+amount, headers,);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return TaxationModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return TaxationModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }
   //get withdraw details api calling
  Future<TransactionModel> withdrawTransaction(dynamic page) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      '${ApiConstant.withdrawTransaction}?page=$page&limit=${StringConstant.pageSize}',
      headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return TransactionModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return TransactionModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }
  // get wallet balance api calling
  Future<PaymentModeModel> getPaymentMode() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.paymentMode,
      headers,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return PaymentModeModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return PaymentModeModel(message: errorMessage, status: response.statusCode);
    }
  }

  // get Amount tax Calculation api calling
  Future<TaxationModel> getPaymentAmountTaxation(String amount) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.walletAmountTaxation+amount,
      headers,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return TaxationModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return TaxationModel(message: errorMessage, status: response.statusCode);
    }
  }
}
