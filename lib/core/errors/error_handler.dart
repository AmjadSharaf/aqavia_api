import 'package:proapiaqavia/core/errors/exceptions.dart';
import 'package:proapiaqavia/core/errors/failure.dart';

class ErrorHandler {
  static Failure handleException(dynamic error) {
    if (error is NetworkException) {
      return NetworkFailure('حدث خطأ في الاتصال بالإنترنت');
    } else if (error is ServerException) {
      return ServerFailure(error.message, error.statusCode);
    } else if (error is ParsingException) {
      return ParsingFailure('خطأ في معالجة البيانات');
    } else if (error is CacheException) {
      return CacheFailure('خطأ في التخزين المؤقت للبيانات');
    } else {
      return  Failure('حدث خطأ غير متوقع')  ;
      
    }
      
    
  }

  static String getErrorMessage(Failure failure) {
    return failure.message;
  }
}