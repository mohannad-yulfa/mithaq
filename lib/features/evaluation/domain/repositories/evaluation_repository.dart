import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/evaluation_entities.dart';

abstract class EvaluationRepository {
  Future<Either<ApiException, List<EvaluationSubmissionEntity>>>
      getAssignedReviews();
  Future<Either<ApiException, Unit>> saveReviewProgress(
      String evaluationId, List<ReviewNoteEntity> notes);
  Future<Either<ApiException, Unit>> submitDecision({
    required String evaluationId,
    required String decision,
    required String comment,
  });
  Future<Either<ApiException, List<SimilarityMatchEntity>>>
      runSemanticSimilarity(String evaluationId);
  Future<Either<ApiException, SummaryResultEntity>> generateExecutiveSummary(
      String evaluationId);
}
