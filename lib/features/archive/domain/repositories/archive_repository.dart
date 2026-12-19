import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/archive_item_entity.dart';

abstract class ArchiveRepository {
  Future<Either<ApiException, List<ArchiveItemEntity>>> getArchiveItems();
}
