

abstract class AppException implements Exception {
  final String message;
  final int statusCode;

  AppException(this.message, this.statusCode);
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message, 0);
}

class ServerException extends AppException {
  ServerException(String message, int statusCode) : super(message, statusCode);
}

class ParsingException extends AppException {
  ParsingException(String message) : super(message, 0);
}

class CacheException extends AppException {
  CacheException(String message) : super(message, 0);
}