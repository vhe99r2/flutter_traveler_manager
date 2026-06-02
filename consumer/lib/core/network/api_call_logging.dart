import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import '../../featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../constant/strings.dart';
import '../services/device_id_service.dart';
import 'custom_interceptor.dart';
import 'end_points.dart';

class ApiLogging extends InterceptorsWrapper {
  final FlutterSecureStorage secureStorage;
  Dio dio = Dio();
  final GoRouter goRouter;
  ApiLogging({required this.secureStorage, required this.goRouter});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    dio.interceptors.add(CustomInterceptor());
    String? accessToken = null;
    String? deviceI=null;
    try {
      accessToken = await secureStorage.read(key: AuthToken);
      deviceI = await secureStorage.read(key: DEVICE_ID);

    } catch (e) {
      //e.
    }

    bool isExternalOrS3Request = options.uri.toString().contains('X-Amz-Algorithm') ||
        !options.uri.toString().startsWith(baseUrl);

    if (!isExternalOrS3Request) {
      String deviceId = await DeviceIdService.getDeviceId();

      options.headers['Content-type'] = 'application/json';
      options.headers['Accept'] = 'application/json';
      options.headers['device-id'] = deviceId;

      if (Platform.isAndroid) {
        options.headers['device-type'] = 'android';
      } else {
        options.headers['device-type'] = 'ios';
      }

      if (options.headers.containsKey(NeedAuth)) {
        if (options.headers[NeedAuth]) {
          if (accessToken != null) {
            options.headers["Authorization"] = "Bearer $accessToken";
          }
        }
        options.headers.remove(NeedAuth);
      }
    }

    // options.headers['x-api-key'] = apiKey;
    // options.headers['api-version'] = apiVersion;
    // options.headers['territory'] = territory;

    print("Url - [${options.uri}] Headers -[${options.headers}] Data - [${options.data}]");
    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    print("Url - [${response.realUri}] Data - [${response.data}]");
    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    print('error ${err.response}');
    print('code ${err.response?.statusCode ?? ""}');

    if (err.response?.statusCode == 401) {
      try {
        final newToken = await _refreshToken();
        if (newToken != null) {
          final opts = err.requestOptions;
          opts.headers["Authorization"] = "Bearer $newToken";
          final response = await dio.fetch(opts);
          return handler.resolve(response);
        } else {

          if(EasyLoading.isShow) {
            EasyLoading.dismiss();
          }

          _logout();
          print('Error refres token: $err');
          return super.onError(err, handler);
        }
      } catch (e) {
        if (EasyLoading.isShow) {
          EasyLoading.dismiss();
        }
        print('Error token $e');
        _logout();
        return super.onError(err, handler);
      }
    }

    super.onError(err, handler);
  }

  Future<String?> _refreshToken() async {
    try {
      dio.options.baseUrl = baseUrl;
      String deviceId = await DeviceIdService.getDeviceId();
      dio.options.headers['device-id'] = deviceId;

      final refreshToken = await secureStorage.read(key: Refresh_Token);
      final response = await dio.post(
        EndPoints.regenrateToken,
        data: {'token': refreshToken},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final newAccessToken = response.data['data']['accessToken'];
        await secureStorage.write(key: AuthToken, value: newAccessToken);
        await secureStorage.write(key: DEVICE_ID, value: deviceId);
        return newAccessToken;
      }
    } catch (e) {
      print('Error refreshing token: $e');
      rethrow ;
    }
    return null;
  }

  void _logout() {

    secureStorage.deleteAll();
    goRouter.go("/signin");
  }
}
