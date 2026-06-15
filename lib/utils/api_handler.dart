import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import '../config/app_shared_pref.dart';

class ApiHandler {
  static Logger logger = Logger();
  static Dio dio = Dio();

  static Future<Map<String, dynamic>> getHeaders() async {
    String? token = Pref.getToken();
    debugPrint("Token =====> $token");
    if (token != null && token.isNotEmpty) {
      return {
        'Content-type': 'application/json',
        'Accept': '*/*',
        'Authorization': "Bearer $token",
      };
    } else {
      debugPrint("in that");
      return {'Content-type': 'application/json', 'Accept': '*/*'};
    }
  }

  static Dio createRequest() {
    return Dio(
      BaseOptions(
        validateStatus: (int? statusCode) {
          if (statusCode != null) {
            if (statusCode >= 100 && statusCode <= 500) {
              return true;
            } else {
              return false;
            }
          } else {
            return false;
          }
        },
        connectTimeout: const Duration(seconds: 20),
        receiveDataWhenStatusError: true,
      ),
    );
  }

  /// get api
  static Future<Response> getRequest(String url) async {
    logger.i("get $url");
    // Map<String, String> header = await getHeaders();
    Response response = await createRequest().get(
      url,
      options: Options(headers: await getHeaders(), responseType: ResponseType.plain),
    );
    logger.i(response);
    return response;
  }

  /// post api
  static Future<Response> postRequest({
    required String url,
    required Map<String, dynamic> data,
  }) async {
    logger.i(url);
    logger.i(data);
    Response response = await createRequest().post(
      url,
      data: jsonEncode(data),
      options: Options(
        method: 'POST',
        headers: {'accept': '*/*', 'Content-Type': 'application/json'},
      ),
    );
    logger.i(response);
    return response;
  }

  /// post token api
  static Future<Response> postTokenRequest({required String url, required String body}) async {
    logger.i(url);
    logger.i(body);
    Response response = await dio.post(
      url,
      data: body,
      options: Options(
        method: 'POST',
        headers: {
          'accept': '*/*',
          'Content-Type': 'application/json',
          'Authorization': "Bearer ${Pref.getToken()}",
        },
        responseType: ResponseType.plain,
      ),
    );
    logger.i(response);
    return response;
  }

  /// multi part
  static Future multiPartRequest({
    required String url,
    File? file,
    Map<String, String>? data,
  }) async {
    logger.i(url);
    logger.i(data);

    var headers = {'accept': '*/*', 'Authorization': "Bearer ${Pref.getToken()}"};
    var request = http.MultipartRequest('POST', Uri.parse(url));
    request.headers.addAll(headers);
    request.fields.addAll(data!);
    if (file != null) {
      request.files.add(await http.MultipartFile.fromPath("PODFile", file.path));
    }

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      return response;
    } else {}
  }
}

bool isUnAuthorized(Response response) {
  final int statusCode = response.statusCode!;
  if (statusCode == 401) return true;
  return false;
}
