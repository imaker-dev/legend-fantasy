import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:fantasy_app/Utils/url_keys.dart';

class ApiServices {
  //initialization of main url
  final String apiUrl = UrlKeys.mainUrl;

  //http post request with main url
  Future<http.Response> postRequest(String apiEndPoint,
      Map<String, dynamic> formData, Map<String, String> headers) async {
    String jsonBody = jsonEncode(formData);
    var uri = Uri.parse(apiUrl + apiEndPoint);

    if (kDebugMode) {
      print('jsonBody $jsonBody');
      print('headers $headers');
      print("Uri $uri");
    }
    // DateTime startTime = DateTime.now();
    http.Response response = await http.post(uri, body: jsonBody, headers: headers);

    // if (kDebugMode) {
    //   DateTime endTime = DateTime.now();
    //   Duration responseTime = endTime.difference(startTime);
    //   print("Response Post time $apiEndPoint: ${responseTime.inMilliseconds} ms");
    // }
    return response;
  }
  //http get request with main url
  Future<http.Response> getRequest(
      String apiEndPoint, Map<String, String> headers) async {
    var uri = Uri.parse(apiUrl + apiEndPoint);

    if (kDebugMode) {
      print("Uri $uri");
      print('Headers $headers');
    }
    http.Response response = await http.get(uri, headers: headers);

    // if (kDebugMode) {
    //   DateTime endTime = DateTime.now();
    //   Duration responseTime = endTime.difference(startTime);
    //   print("Response Get time $apiEndPoint: ${responseTime.inMilliseconds} ms");
    // }
    return response;
  }
  //http put request with main url
  Future<http.Response> putRequest(String apiEndPoint,
      Map<String, dynamic> formData, Map<String, String> headers) async {
    String jsonBody = jsonEncode(formData);

    var uri = Uri.parse(apiUrl + apiEndPoint);
    if (kDebugMode) {
      print('jsonBody $jsonBody');
      print("Uri $uri");
      print('Headers $headers');
    }
    http.Response response =
        await http.put(uri, body: jsonBody, headers: headers);

    return response;
  }
  //http multipart request with main url
  Future<http.Response> postMultipart(
    String apiEndPoint,
    Map<String, String> headers,
    String filePath, {
    String? fileName,
    Map<String, dynamic>? formBody,
  }) async {
    var uri = Uri.parse(apiUrl + apiEndPoint);
    var request = http.MultipartRequest("POST", uri);
    if (kDebugMode) {
      print('jsonBody $formBody');
      print("Uri $uri");
    }
    if (filePath.isNotEmpty) {
      String mimeType = '';
      if (filePath.endsWith('.pdf')) {
        mimeType = 'application/pdf';
      } else if (filePath.endsWith('.jpg') || filePath.endsWith('.jpeg')) {
        mimeType = 'image/jpeg';
      } else if (filePath.endsWith('.png')) {
        mimeType = 'image/png';
      }else if (filePath.endsWith('.mp4')) {
        mimeType = 'video/mp4';
      } else if (filePath.endsWith('.avi')) {
        mimeType = 'video/x-msvideo';
      }
      if(mimeType.isNotEmpty){
        var mimeTypeParts = mimeType.split('/');
        http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
          'file', filePath,
          contentType: MediaType(mimeTypeParts[0], mimeTypeParts[1]),
        );
        request.files.add(multipartFile);
      }
    }
    Map<String, dynamic> body  =  formBody ??{};
    for (var entry in body.entries ) {
      request.fields[entry.key] = entry.value.toString();
    }
    for (var entry in headers.entries) {
      request.headers[entry.key] = entry.value;
    }
    try {
      var streamedResponse = await request.send().timeout(
            const Duration(seconds: 1400));
      try {
        var response = await http.Response.fromStream(streamedResponse);
        return response;
      } catch (e) {
        return Future.error("Something went wrong");
      }
    } on Exception {
      return Future.error("Something went wrong");
    }
  }
  //http post multipart request for multiple files with main url
  Future<http.Response> postMultipartMultipleFiles({
    required String apiEndPoint,
    required Map<String, String> headers,
    required String frontImagePath,
    required String backImagePath,
    Map<String, dynamic>? formBody,
  }) async {
    var uri = Uri.parse(apiUrl + apiEndPoint);
    var request = http.MultipartRequest("POST", uri);
    if (kDebugMode) {
      print('frontImagePath $frontImagePath');
      print('backImagePath $backImagePath');
      print("Uri $uri");
    }
    // Add front image
    if (frontImagePath.isNotEmpty) {
      http.MultipartFile frontImage = await http.MultipartFile.fromPath(
        'front_image', // API parameter name for front image
        frontImagePath, contentType: MediaType('image', 'jpg'),
      );
      request.files.add(frontImage);
    }
    // Add back image
    if (backImagePath.isNotEmpty) {
      http.MultipartFile backImage = await http.MultipartFile.fromPath(
        'back_image', // API parameter name for back image
        backImagePath, contentType: MediaType('image', 'jpg'),
      );
      request.files.add(backImage);
    }
    // Add form body
    Map<String, dynamic> body = formBody ?? {};
    for (var entry in body.entries) {
      request.fields[entry.key] = entry.value.toString();
    }
    // Add headers
    for (var entry in headers.entries) {
      request.headers[entry.key] = entry.value;
    }
    try {
      var streamedResponse = await request.send().timeout(
        const Duration(seconds: 1400));
      try {
        var response = await http.Response.fromStream(streamedResponse);
        return response;
      } catch (e) {
        return Future.error("Something went wrong");
      }
    } on Exception {
      return Future.error("Something went wrong");
    }
  }
}
