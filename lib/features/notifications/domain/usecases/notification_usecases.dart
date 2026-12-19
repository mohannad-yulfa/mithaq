import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotificationsUseCase {
  final NotificationRepository _repo;
  GetNotificationsUseCase(this._repo);
  Future<Either<ApiException, List<NotificationEntity>>> call() =>
      _repo.getNotifications();
}

class MarkNotificationReadUseCase {
  final NotificationRepository _repo;
  MarkNotificationReadUseCase(this._repo);
  Future<Either<ApiException, Unit>> call(String id) => _repo.markAsRead(id);
}

class MarkAllNotificationsReadUseCase {
  final NotificationRepository _repo;
  MarkAllNotificationsReadUseCase(this._repo);
  Future<Either<ApiException, Unit>> call() => _repo.markAllAsRead();
}
