import 'package:dio/dio.dart';

class AuthInterceptor extends QueuedInterceptor{
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    
    super.onRequest(options, handler);
  }
}