class ServerException implements Exception {
  final String message;
  const ServerException({this.message = 'Error del servidor'});
}

class AuthException implements Exception {
  final String message;
  const AuthException({required this.message});
}