import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<Either<ApiException, List<NotificationEntity>>> getNotifications();
  Future<Either<ApiException, Unit>> markAsRead(String id);
  Future<Either<ApiException, Unit>> markAllAsRead();
}
