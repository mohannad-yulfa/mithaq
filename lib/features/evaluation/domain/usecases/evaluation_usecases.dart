import 'package:dartz/dartz.dart';
import '../../../../core/network/api_exceptions.dart';
import '../entities/evaluation_entities.dart';
import '../repositories/evaluation_repository.dart';

class GetAssignedReviewsUseCase {
  final EvaluationRepository _repo;
  GetAssignedReviewsUseCase(this._repo);
  Future<Either<ApiException, List<EvaluationSubmissionEntity>>> call() =>
      _repo.getAssignedReviews();
}

class SaveReviewProgressUseCase {
  final EvaluationRepository _repo;
  SaveReviewProgressUseCase(this._repo);
  Future<Either<ApiException, Unit>> call(
          String id, List<ReviewNoteEntity> notes) =>
      _repo.saveReviewProgress(id, notes);
}

class SubmitEvaluationDecisionUseCase {
  final EvaluationRepository _repo;
  SubmitEvaluationDecisionUseCase(this._repo);
  Future<Either<ApiException, Unit>> call({
    required String evaluationId,
    required String decision,
    required String comment,
  }) =>
      _repo.submitDecision(
          evaluationId: evaluationId, decision: decision, comment: comment);
}

class RunSemanticSimilarityUseCase {
  final EvaluationRepository _repo;
  RunSemanticSimilarityUseCase(this._repo);
  Future<Either<ApiException, List<SimilarityMatchEntity>>> call(String id) =>
      _repo.runSemanticSimilarity(id);
}

class GenerateExecutiveSummaryUseCase {
  final EvaluationRepository _repo;
  GenerateExecutiveSummaryUseCase(this._repo);
  Future<Either<ApiException, SummaryResultEntity>> call(String id) =>
      _repo.generateExecutiveSummary(id);
}
