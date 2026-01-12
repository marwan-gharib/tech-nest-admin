class CacheException implements Exception {
  final String message;

  CacheException({this.message = "Something went wrong. Please try again."});
}
