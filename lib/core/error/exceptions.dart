/// Base class for all exceptions in the application
class AppException implements Exception {
  final String message;
  
  AppException(this.message);
  
  @override
  String toString() => message;
}

/// Exception for server-related errors (for future API integration)
class ServerException extends AppException {
  ServerException(super.message);
}

/// Exception for cache-related errors
class CacheException extends AppException {
  CacheException(super.message);
}

/// Exception for network connection errors
class NetworkException extends AppException {
  NetworkException(super.message);
}

/// Exception for data parsing errors
class DataParsingException extends AppException {
  DataParsingException(super.message);
}

/// Exception for asset loading errors (mock data)
class AssetLoadException extends AppException {
  AssetLoadException(super.message);
}

/// Exception for validation errors
class ValidationException extends AppException {
  ValidationException(super.message);
}
