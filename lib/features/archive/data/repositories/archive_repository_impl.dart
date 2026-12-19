import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../domain/entities/archive_item_entity.dart';
import '../../domain/repositories/archive_repository.dart';
import '../datasources/archive_remote_datasource.dart';

class ArchiveRepositoryImpl implements ArchiveRepository {
  final ArchiveRemoteDataSource _remote;
  ArchiveRepositoryImpl(this._remote);

  @override
  Future<Either<ApiException, List<ArchiveItemEntity>>>
      getArchiveItems() async {
    try {
      return Right(await _remote.getArchiveItems());
    } on ApiException catch (e) {
      return Left(e);
    }
  }
}
