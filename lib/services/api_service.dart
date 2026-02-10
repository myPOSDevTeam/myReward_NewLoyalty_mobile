import 'package:dio/dio.dart';
import 'package:loyaltyapp/services/common.dart';

// class ApiService {
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: "https://myrewards-new.24x7retail.store/api/v1/",
//       // baseUrl: "http://192.168.11.240:7521/api/v1/",
//       connectTimeout: const Duration(seconds: 10000),
//       receiveTimeout: const Duration(seconds: 10000),
//       headers: {
//         "Content-Type": "application/json",
//       },
//     ),
//   );

//   static Future<Map<String, String>> _getHeaders() async {
//     final token = Common.bearerToken ?? '';
//     return {
//       "Content-Type": "application/json",
//       "Authorization": "Bearer $token",
//     };
//   }

//   // POST (without auth)
//   static Future<Response> postRequest(
//       String endpoint, Map<String, dynamic> data) async {
//     try {
//       final response = await _dio.post(endpoint, data: data);
//       return response;
//     } on DioException catch (e) {
//       throw Exception(_handleError(e));
//     }
//   }

//   // POST (with auth)
//   static Future<Response> postRequestWithAuth(
//       String endpoint, Map<String, dynamic>? data,
//       {required String token}) async {
//     try {
//       final response = await _dio.post(
//         endpoint,
//         data: data,
//         options: Options(headers: await _getHeaders()),
//       );
//       print(Common.bearerToken);
//       return response;
//     } on DioException catch (e) {
//       throw Exception(_handleError(e));
//     }
//   }

//   // GET
//   static Future<Response> getRequest(String endpoint,
//       {Map<String, dynamic>? params,
//       required Map<String, String> headers}) async {
//     try {
//       final response = await _dio.get(
//         endpoint,
//         queryParameters: params,
//         options: Options(headers: await _getHeaders()),
//       );
//       return response;
//     } on DioException catch (e) {
//       throw Exception(_handleError(e));
//     }
//   }

//   // PUT
//   static Future<Response> putRequest(
//       String endpoint, Map<String, dynamic> data) async {
//     try {
//       final response = await _dio.put(endpoint,
//           data: data, options: Options(headers: await _getHeaders()));
//       return response;
//     } on DioException catch (e) {
//       throw Exception(_handleError(e));
//     }
//   }

//   // DELETE
//   static Future<Response> deleteRequest(String endpoint) async {
//     try {
//       final response = await _dio.delete(endpoint,
//           options: Options(headers: await _getHeaders()));
//       return response;
//     } on DioException catch (e) {
//       throw Exception(_handleError(e));
//     }
//   }

//   // Error Handling
//   static String _handleError(DioException e) {
//     if (e.type == DioExceptionType.connectionTimeout)
//       return "Connection timed out.";
//     if (e.type == DioExceptionType.receiveTimeout)
//       return "Server took too long to respond.";
//     if (e.type == DioExceptionType.connectionError)
//       return "No Internet connection.";
//     if (e.type == DioExceptionType.badResponse)
//       return "Server error: ${e.response?.statusCode}";
//     return "Unexpected error: ${e.message}";
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

enum ApiMethod { GET, POST, PUT, DELETE }

class ApiService {
  // static String baseURL = 
  // 'https://myrewards-new.24x7retail.store/api/v1/';
  static String baseURL =
  'https://haunting-sommer-unsyllogistically.ngrok-free.dev/api/v1/';
      // 'https://nakesha-fabaceous-marquerite.ngrok-free.dev/api/v1/';
  // 'http://192.168.11.240:7521/api/v1/';

  static String bearerToken = '';

  static Dio get _dio {
    final BaseOptions options = BaseOptions(
      baseUrl: baseURL,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      receiveDataWhenStatusError: true,
      validateStatus: (status) => true,
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
      },
    );
    return Dio(options);
  }

  /// Unified API caller
  static Future<Response<dynamic>?> call(
    String endpoint,
    ApiMethod method, {
    Map<String, dynamic>? data,
    FormData? formData,
    bool authorized = true,
    bool errorToast = true,
    bool successToast = false,
    int successCode = 200,
    Map<String, dynamic>? body,
  }) async {
    try {
      final Dio dio = _dio;

      final Options options = Options(headers: {});

      if (authorized) {
        options.headers?[HttpHeaders.authorizationHeader] =
            'Bearer $bearerToken';
      }

      dynamic requestData = data;

      if (formData != null) {
        requestData = formData;
      } else if (data != null) {
        requestData = jsonEncode(data);
        options.headers?[HttpHeaders.contentTypeHeader] = 'application/json';
      }

      Response response;

      switch (method) {
        case ApiMethod.GET:
          response = await dio.get(endpoint, options: options);
          break;
        case ApiMethod.POST:
          response =
              await dio.post(endpoint, data: requestData, options: options);
          break;
        case ApiMethod.PUT:
          response =
              await dio.put(endpoint, data: requestData, options: options);
          break;
        case ApiMethod.DELETE:
          response =
              await dio.delete(endpoint, data: requestData, options: options);
          break;
      }

      final result = response.data;

      // if (response.statusCode != successCode) {
      //   if (errorToast) {
      //     final message = result?['message'] ?? 'Something went wrong';
      //     EasyLoading.showToast(message,
      //         toastPosition: EasyLoadingToastPosition.bottom);
      //   }
      // } else if (successToast) {
      //   EasyLoading.showToast(result['message'] ?? 'Success',
      //       toastPosition: EasyLoadingToastPosition.bottom);
      // }

      if (response.statusCode != successCode) {
        if (errorToast) {
          String message = 'Something went wrong';

          if (result is Map<String, dynamic>) {
            message = result['message'] ?? message;
          } else if (result is String) {
            message = result;
          }

          // EasyLoading.showToast(
          //   message,
          //   toastPosition: EasyLoadingToastPosition.bottom,
          // );
        }
      } else if (successToast) {
        String message = 'Success';

        if (result is Map<String, dynamic>) {
          message = result['message'] ?? message;
        } else if (result is String) {
          message = result;
        }

        EasyLoading.showToast(
          message,
          toastPosition: EasyLoadingToastPosition.bottom,
        );
      }

      return response;
    } catch (e) {
      EasyLoading.showToast('Unexpected error',
          toastPosition: EasyLoadingToastPosition.bottom);
      return null;
    }
  }
}
