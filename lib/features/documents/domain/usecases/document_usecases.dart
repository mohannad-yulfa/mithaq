import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/document_entities.dart';
import '../repositories/document_repository.dart';

class GetDocumentsUseCase {
  final DocumentRepository _repo;
  GetDocumentsUseCase(this._repo);
  Future<Either<ApiException, List<DocumentEntity>>> call() => _repo.getDocuments();
}

class GetMyTasksUseCase {
  final DocumentRepository _repo;
  GetMyTasksUseCase(this._repo);
  Future<Either<ApiException, List<TaskItemEntity>>> call() => _repo.getMyTasks();
}

class UploadNewVersionUseCase {
  final DocumentRepository _repo;
  UploadNewVersionUseCase(this._repo);
  Future<Either<ApiException, DocumentVersionEntity>> call({
    required String documentId,
    required String fileName,
    required String notes,
  }) =>
      _repo.uploadNewVersion(documentId: documentId, fileName: fileName, notes: notes);
}

class SubmitForReviewUseCase {
  final DocumentRepository _repo;
  SubmitForReviewUseCase(this._repo);
  Future<Either<ApiException, Unit>> call(String documentId) =>
      _repo.submitForReview(documentId);
}

class JoinByCodeUseCase {
  final DocumentRepository _repo;
  JoinByCodeUseCase(this._repo);
  Future<Either<ApiException, Unit>> call(String code) => _repo.joinByCode(code);
}
