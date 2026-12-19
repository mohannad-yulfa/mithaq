import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/document_entities.dart';

abstract class DocumentRepository {
  Future<Either<ApiException, List<DocumentEntity>>> getDocuments();
  Future<Either<ApiException, List<TaskItemEntity>>> getMyTasks();
  Future<Either<ApiException, DocumentVersionEntity>> uploadNewVersion({
    required String documentId,
    required String fileName,
    required String notes,
  });
  Future<Either<ApiException, Unit>> submitForReview(String documentId);
  Future<Either<ApiException, Unit>> joinByCode(String code);
}
