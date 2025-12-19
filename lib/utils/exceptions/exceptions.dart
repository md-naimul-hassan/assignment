class NoInternetException implements Exception {}

class ApiException implements Exception {
  final int code;
  final String message;

  ApiException(this.code, this.message);
}
