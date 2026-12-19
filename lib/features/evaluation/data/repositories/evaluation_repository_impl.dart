import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../domain/entities/evaluation_entities.dart';
import '../../domain/repositories/evaluation_repository.dart';
import '../datasources/evaluation_remote_datasource.dart';

class EvaluationRepositoryImpl implements EvaluationRepository {
  final EvaluationRemoteDataSource _remote;
  EvaluationRepositoryImpl(this._remote);

  @override
  Future<Either<ApiException, List<EvaluationSubmissionEntity>>>
      getAssignedReviews() async {
    try {
      return Right(await _remote.getAssignedReviews());
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> saveReviewProgress(
      String evaluationId, List<ReviewNoteEntity> notes) async {
    try {
      await _remote.saveReviewProgress(evaluationId, notes);
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, Unit>> submitDecision({
    required String evaluationId,
    required String decision,
    required String comment,
  }) async {
    try {
      await _remote.submitDecision(
        evaluationId: evaluationId,
        decision: decision,
        comment: comment,
      );
      return const Right(unit);
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, List<SimilarityMatchEntity>>>
      runSemanticSimilarity(String evaluationId) async {
    try {
      return Right(await _remote.runSemanticSimilarity(evaluationId));
    } on ApiException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<ApiException, SummaryResultEntity>> generateExecutiveSummary(
      String evaluationId) async {
    try {
      return Right(await _remote.generateExecutiveSummary(evaluationId));
    } on ApiException catch (e) {
      return Left(e);
    }
  }
}
