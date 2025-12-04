import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decode/jwt_decode.dart';

class DioClient {

  String? token;
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://admin.izocloud.com/api',
      validateStatus: (statusCode) {
        if (statusCode == null) {
          return false;
        }
        if (statusCode == 404) {
          // your http status code
          return true;
        } else {
          return statusCode >= 200 && statusCode < 300;
        }
      },
      connectTimeout: const Duration(milliseconds: 5000),
      sendTimeout: const Duration(milliseconds: 5000),
      receiveTimeout: const Duration(milliseconds: 5000),
    ),
  );

  DioClient() {
    dio.interceptors.add(
      InterceptorsWrapper(onRequest: (options, handler) async {
        return handler.next(options);
      },
          onResponse: (response, handler) {
            return handler.next(response);
          },
          onError: (err, handler) async {
            if (err.response?.statusCode ==
                404) // username or password is not correct .
                {
              err.response?.data['message'];
              return handler.next(err);
            } else if (err.type == DioExceptionType.connectionError) {
              return  handler.next(err);
            } else {
              debugPrint('Error Dio ${err.type}');
              return handler.next(err);
            }
          }),
    );
  }

  bool isTokenExpired(String token) {
    DateTime? expiryDate = Jwt.getExpiryDate(token);
    bool isExpired = expiryDate!.compareTo(DateTime.now()) < 0;
    return isExpired;
  }

  Future<Response> postDio({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    return await dio
        .post(path,
        options: Options(headers: {
          HttpHeaders.contentTypeHeader: "application/json",
        }),
        data: data)
        .then((value) {
      return value;
    });
  }

  Future<Response> getDio({
    required String path,
    required String deviceID,
    required String companyName,
  }) async {
    final data = await dio.get(
      path,
      // options: Options(headers: {
      //   // "Content-Type": "application/json",
      //   // "Accept": "application/json",
      //   //HttpHeaders.accessControlAllowOriginHeader()
      //   HttpHeaders.contentTypeHeader: "application/json",
      //   'device_id': deviceID,
      //   'company_name': companyName,
      // }),
    );
    return data;
  }

}

