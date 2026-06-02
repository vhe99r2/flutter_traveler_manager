import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/network/custom_interceptor.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/core/services/notification_service.dart';

import '../../features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../features/signin/presentation/pages/signin_screen.dart';
import '../constant/strings.dart';
import '../services/device_id_service.dart';

class ApiLogging extends InterceptorsWrapper {
  final FlutterSecureStorage secureStorage;
  Dio dio = Dio();
  final GoRouter goRouter;
  ApiLogging({required this.secureStorage, required this.goRouter}) {
    dio.interceptors.add(CustomInterceptor());
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String deviceId = await DeviceIdService.getDeviceId();
    // options.headers['Content-type'] = 'application/json';
    if (options.data is FormData) {
      options.headers.remove('Content-Type');
      options.headers.remove('Content-type');
      options.headers.remove('content-type');
    } else {
      options.headers['Content-type'] = 'application/json';
    }
    options.headers['Accept'] = 'application/json';
    options.headers['device-id'] = deviceId;

    if(Platform.isAndroid){
      options.headers['device-type'] = 'android';
    }else{
      options.headers['device-type'] = 'ios';
    }


    try{

      String? accessToken = await secureStorage.read(key: AuthToken);
      if (options.headers.containsKey(NeedAuth)) {
        if (options.headers[NeedAuth]) {
          options.headers["Authorization"] = "Bearer $accessToken";
        }
        options.headers.remove(NeedAuth);
      }
    }catch(e){
print( " error ---> ${e.toString()}");
    }



    // options.headers['x-api-key'] = apiKey;
    // options.headers['api-version'] = apiVersion;
    // options.headers['territory'] = territory;

    print(
        "Url - [${options.uri}] Headers -[${options.headers}] Data - [${options.data}]");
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
          if (EasyLoading.isShow) {
            EasyLoading.dismiss();
          }

          _logout();
          print('Error refreshing token: $err');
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
      String deviceId = await DeviceIdService.getDeviceId();
      dio.options.baseUrl = baseUrl;
      dio.options.headers['device-id'] = deviceId;
      final refreshToken = await secureStorage.read(key: RefreshToken);
      final response = await dio.post(
        EndPoints.regenrateToken,
        data: {'token': refreshToken},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final newAccessToken = response.data['data']['accessToken'];
        IOSOptions iosOptions =  IOSOptions(
          accessibility: KeychainAccessibility.unlocked_this_device,
          synchronizable: false,
        );
        await secureStorage.write(key: AuthToken, value: newAccessToken,iOptions: iosOptions);
        return newAccessToken;
      }
    } catch (e) {
      print('Error refreshing token: $e');
      rethrow;
    }
    return null;
  }

  void _logout() {
    secureStorage.deleteAll();
    goRouter.go("/signin");
  }
}
