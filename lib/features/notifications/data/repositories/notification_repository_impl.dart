import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource _remote;
  NotificationRepositoryImpl(this._remote);

  @override
  Future<Either<ApiException, List<NotificationEntity>>>
      getNotifications() async {
    try {
      return Right(await _remote.getNotifications());
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> markAsRead(String id) async {
    await _remote.markAsRead(id);
    return const Right(unit);
  }

  @override
  Future<Either<ApiException, Unit>> markAllAsRead() async {
    await _remote.markAllAsRead();
    return const Right(unit);
  }
}
