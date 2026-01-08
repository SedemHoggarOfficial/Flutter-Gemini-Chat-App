class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => 'AppException: $message ${code != null ? '($code)' : ''}';
}

class NetworkException extends AppException {
  NetworkException([String? message]) 
    : super(message ?? 'No internet connection. Please check your network.');
}

class ApiException extends AppException {
  final int? statusCode;
  ApiException(String message, {this.statusCode, String? code}) 
    : super(message, code);
}

class AuthException extends AppException {
  AuthException([String? message]) 
    : super(message ?? 'Authentication failed. Please check your API key.');
}

class UnknownException extends AppException {
  UnknownException([String? message]) 
    : super(message ?? 'An unexpected error occurred.');
}
