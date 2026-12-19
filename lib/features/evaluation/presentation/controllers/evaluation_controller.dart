import 'package:get/get.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/evaluation_entities.dart';
import '../../domain/usecases/evaluation_usecases.dart';

class EvaluationController extends GetxController {
  final GetAssignedReviewsUseCase getAssignedReviewsUseCase;
  final SaveReviewProgressUseCase saveReviewProgressUseCase;
  final SubmitEvaluationDecisionUseCase submitDecisionUseCase;
  final RunSemanticSimilarityUseCase runSemanticSimilarityUseCase;
  final GenerateExecutiveSummaryUseCase generateSummaryUseCase;

  EvaluationController({
    required this.getAssignedReviewsUseCase,
    required this.saveReviewProgressUseCase,
    required this.submitDecisionUseCase,
    required this.runSemanticSimilarityUseCase,
    required this.generateSummaryUseCase,
  });

  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxBool isRunningSimilarity = false.obs;
  final RxBool isRunningSummary = false.obs;

  final RxList<EvaluationSubmissionEntity> assignedReviews =
      <EvaluationSubmissionEntity>[].obs;
  final RxList<SimilarityMatchEntity> similarityMatches =
      <SimilarityMatchEntity>[].obs;
  final Rxn<SummaryResultEntity> summaryResult = Rxn<SummaryResultEntity>();

  @override
  void onInit() {
    super.onInit();
    loadReviews();
  }

  Future<void> loadReviews() async {
    isLoading.value = true;
    final res = await getAssignedReviewsUseCase();
    res.fold((_) {}, assignedReviews.assignAll);
    isLoading.value = false;
  }

  EvaluationSubmissionEntity? findById(String id) =>
      assignedReviews.firstWhereOrNull((e) => e.id == id);

  void addNote(String evaluationId, String sectionTitle, String noteText) {
    final idx = assignedReviews.indexWhere((e) => e.id == evaluationId);
    if (idx == -1) return;
    final item = assignedReviews[idx];
    final note = ReviewNoteEntity(
      id: 'note-${DateTime.now().millisecondsSinceEpoch}',
      sectionTitle: sectionTitle,
      note: noteText,
      createdAt: '2026-12-17 16:15',
    );
    assignedReviews[idx] = item.copyWith(notes: [note, ...item.notes]);
  }

  Future<void> saveProgress(String evaluationId) async {
    final item = findById(evaluationId);
    if (item == null) return;
    isSaving.value = true;
    final res = await saveReviewProgressUseCase(evaluationId, item.notes);
    isSaving.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (_) => AppToast.success('progress_saved'.tr),
    );
  }

  Future<bool> submitDecision({
    required String evaluationId,
    required String decision,
    required String comment,
  }) async {
    isSaving.value = true;
    final res = await submitDecisionUseCase(
      evaluationId: evaluationId,
      decision: decision,
      comment: comment,
    );
    isSaving.value = false;
    return res.fold(
      (err) {
        AppToast.error(err.message);
        return false;
      },
      (_) {
        final idx = assignedReviews.indexWhere((e) => e.id == evaluationId);
        if (idx != -1) {
          final status = switch (decision) {
            'approve' => DocumentStatus.approved,
            'request_revisions' => DocumentStatus.changesRequested,
            _ => DocumentStatus.rejected,
          };
          assignedReviews[idx] = assignedReviews[idx].copyWith(status: status);
        }
        AppToast.success('decision_submitted'.tr);
        return true;
      },
    );
  }

  Future<void> runSimilarityCheck(String evaluationId) async {
    isRunningSimilarity.value = true;
    final res = await runSemanticSimilarityUseCase(evaluationId);
    isRunningSimilarity.value = false;
    res.fold((err) => AppToast.error(err.message), similarityMatches.assignAll);
  }

  Future<void> runSummaryGeneration(String evaluationId) async {
    isRunningSummary.value = true;
    final res = await generateSummaryUseCase(evaluationId);
    isRunningSummary.value = false;
    res.fold(
      (err) => AppToast.error(err.message),
      (s) => summaryResult.value = s,
    );
  }
}
