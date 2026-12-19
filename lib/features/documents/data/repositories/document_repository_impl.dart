import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../domain/entities/document_entities.dart';
import '../../domain/repositories/document_repository.dart';
import '../datasources/document_remote_datasource.dart';

class DocumentRepositoryImpl implements DocumentRepository {
  final DocumentRemoteDataSource _remote;
  DocumentRepositoryImpl(this._remote);

  @override
  Future<Either<ApiException, List<DocumentEntity>>> getDocuments() async {
    try {
      return Right(await _remote.getDocuments());
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, List<TaskItemEntity>>> getMyTasks() async {
    try {
      return Right(await _remote.getMyTasks());
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, DocumentVersionEntity>> uploadNewVersion({
    required String documentId,
    required String fileName,
    required String notes,
  }) async {
    try {
      return Right(await _remote.uploadNewVersion(
        documentId: documentId,
        fileName: fileName,
        notes: notes,
      ));
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> submitForReview(String documentId) async {
    try {
      await _remote.submitForReview(documentId);
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> joinByCode(String code) async {
    try {
      await _remote.joinByCode(code);
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }
}
