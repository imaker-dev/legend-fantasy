import 'dart:convert';

import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/statement_type_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class StatementRepo{
  String? token;
  Future<VerifyDetailModel> downloadStatement(dynamic sortType ) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      "${ApiConstant.pdfDownload}?sortType=$sortType", headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return VerifyDetailModel(status: jsonResponse['status'], message: jsonResponse['message'],
          data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return VerifyDetailModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }
  Future<StatementTypeModel> statementTypeList() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
        ApiConstant.transactionStatementType, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return StatementTypeModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return StatementTypeModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }

  Future<VerifyDetailModel> dowanloadDepositInvoice(String transactionId) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
        ApiConstant.depositInvoiceDowanload+transactionId, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return VerifyDetailModel(status: jsonResponse['status'], message: jsonResponse['message'],
          data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return VerifyDetailModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }
  Future<VerifyDetailModel> dowanloadWithdrawalsInvoice(String transactionId) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
        ApiConstant.withdrawalInvoiceDowanload+transactionId, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return VerifyDetailModel(status: jsonResponse['status'], message: jsonResponse['message'],
          data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      return VerifyDetailModel(status: errorResponse['status'], message: errorResponse['message'],);
    }
  }
}