import 'dart:io';

import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';

class CustomInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add common headers like Authorization or Content-Type
    options.baseUrl=baseUrl;
    // options.headers["Content-Type"] = "application/json";
    if (options.data is FormData) {
      options.headers.remove('Content-Type');
      options.headers.remove('Content-type');
      options.headers.remove('content-type');
    } else {
      options.headers["Content-Type"] = "application/json";
    }
    if(Platform.isAndroid){
      options.headers['device-type'] = 'android';
    }else{
      options.headers['device-type'] = 'ios';
    }

    // Log request details
    print("Request: ${options.method} ${options.path}");
    print("Request: ${options.method} ${options.uri}");
    print("Headers: ${options.headers}");
    print("Request Data: ${options.data}");
    
    super.onRequest(options, handler); // continue to the next interceptor
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log the response details
    print("Response: ${response.statusCode} ${response.data}");
    
    super.onResponse(response, handler); // continue to the next interceptor
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle different error types (e.g., token expiration)
    if (err.response?.statusCode == 401) {
      // Handle unauthorized access, possibly refresh the token
      print("Unauthorized, redirecting to login...");
    }
    
    // Log the error
    print("Error: ${err.message}");
    
    super.onError(err, handler); // continue to the next interceptor
  }
}
