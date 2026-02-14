import 'dart:convert';
import 'dart:developer';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/verification_option_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class VerifyDetailsRepo {
  String? token;
  //image aadhaar verification api api calling
  Future<VerifyDetailModel> updateAadhaarImage(
      String filePath1, String filePath2) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postMultipartMultipleFiles(
        apiEndPoint: ApiConstant.uploadAadhaarCardImage,
        headers: headers,
        frontImagePath: filePath1,
        backImagePath: filePath2,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: jsonResponse['status'],
            data: [VerifyDetailData.fromJson(jsonResponse['data'])],
            message: jsonResponse['message']);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //aadhaar number verification api calling
  Future<VerifyDetailModel> verifyAadhaarNumber(String aadhaarNumber) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .getRequest(ApiConstant.getAadhaarOtp + aadhaarNumber, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: jsonResponse['status'],
            message: jsonResponse['message'],
            data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //Get Digital Locker webview api calling
  Future<CommonModel> getDigitalLockerWebview() async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.getDigitalLockerWebView , headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['data']['status'], '',
            jsonResponse['data']['url'], '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return CommonModel(
            response.statusCode, errorResponse['message'], "", "");
      }
    } catch (e) {
      return CommonModel(404, StringConstant.internalServerError, "", "");
    }
  }

  //Get Digital Locker Verify api calling
  Future<VerifyDetailModel> getDigitalLockerVerify(String code) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .getRequest(ApiConstant.getDigitalLockerVerify + code, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: jsonResponse['status'],
            message: jsonResponse['message'],
            data: [VerifyDetailData.fromJson(jsonResponse['accountDetails'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: 400, message: errorResponse['message']);
      }
    } catch (e) {
      return VerifyDetailModel(
          status: 404, message: StringConstant.internalServerError);
    }
  }

  //otp verify aadhaar api calling
  Future<VerifyDetailModel> submitAadhaarOTPVerify(
      String refId, String otp) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .getRequest("${ApiConstant.submitAadhaarOtp + refId}/$otp", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: jsonResponse['status'],
            message: jsonResponse['message'],
            data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //pan verification api calling
  Future<VerifyDetailModel> updatePanCardImageWithDetails(
      String filePath, Map<String, String> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postMultipart(
          ApiConstant.uploadPanCardDetails, headers, filePath,
          formBody: formData);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel(
            status: jsonResponse['status'],
            data: [VerifyDetailData.fromJson(jsonResponse['data'])],
            message: jsonResponse['message']);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: StringConstant.internalServerError, status: 0);
    }
  }

  //get verify status api calling
  Future<VerifyDetailModel> verifyStatus() async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .getRequest(ApiConstant.verificationStatus, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerifyDetailModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //upload bank details api calling
  Future<VerifyDetailModel> uploadBankDetails(
      String filePath, Map<String, String> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postMultipart(
          ApiConstant.uploadBankDetails, headers, filePath,
          formBody: formData);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == ApiConstant.sucess2 ||
            jsonResponse['status'] == ApiConstant.sucess1) {
          return VerifyDetailModel(
              status: jsonResponse['status'],
              message: jsonResponse['message'],
              data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
        } else {
          return VerifyDetailModel(
              status: jsonResponse['status'], message: jsonResponse['message']);
        }
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //get bank detail from ifsc api calling
  Future<VerifyDetailModel> getBankDetailIFSC(String ifscCode) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.getBankDetailsThroughIFSC + ifscCode, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == ApiConstant.sucess2 ||
            jsonResponse['status'] == ApiConstant.sucess1) {
          return VerifyDetailModel(
              status: jsonResponse['status'],
              message: jsonResponse['message'],
              data: [VerifyDetailData.fromJson(jsonResponse['data'])]);
        } else {
          return VerifyDetailModel(
              status: jsonResponse['status'], message: jsonResponse['message']);
        }
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerifyDetailModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return VerifyDetailModel(message: e.toString(), status: 0);
    }
  }

  //get verify status api calling
  Future<VerificationOptionModel> getVerificationOption() async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .getRequest(ApiConstant.verificationOptions, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return VerificationOptionModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return VerificationOptionModel(
             status: response.statusCode);
      }
    } catch (e) {
      return VerificationOptionModel(  status: 0);
    }
  }

}
