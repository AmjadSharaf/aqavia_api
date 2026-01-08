import 'package:dio/dio.dart';
import 'package:proapiaqavia/core/errors/exceptions.dart';

String url = "http://jsonplaceholder.typicode.com";



class DioClient {
  final Dio _dio=Dio(BaseOptions(
    baseUrl: url,
    connectTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 10),
    responseType: ResponseType.json,
  ));


  DioClient(){
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }



  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }



dynamic _handleDioError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout 
    || error.type == DioExceptionType.receiveTimeout 
    || error.type == DioExceptionType.sendTimeout) {
      throw NetworkException('انتهت مهلة الاتصال ');
      
    }else if (error.type == DioExceptionType.badResponse) {
      
      throw ServerException(
        'خطأ في الخادم: ${error.response?.statusCode}', 
        error.response?.statusCode ?? 500); 
      
      
    } else if (error.type == DioExceptionType.unknown) {
      throw NetworkException('  لا يوجد اتصال بالإنترنت');
      
    } else {
      throw NetworkException('حدث خطأ غير متوقع');

    }
  }
}
