import 'package:sweet_shop_a/core/errors/error_model.dart';

class ServerException implements Exception {
  final ErrModel errorModel;

  ServerException({required this.errorModel});
}

class OfflineException implements Exception {}

class EmptyCacheException implements Exception {}
