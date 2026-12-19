import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/archive_item_entity.dart';
import '../repositories/archive_repository.dart';

class GetArchiveItemsUseCase {
  final ArchiveRepository _repo;
  GetArchiveItemsUseCase(this._repo);
  Future<Either<ApiException, List<ArchiveItemEntity>>> call() =>
      _repo.getArchiveItems();
}
