import 'package:get/get.dart';
import '../../../../core/utils/app_toast.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/document_entities.dart';
import '../../domain/usecases/document_usecases.dart';

class DocumentController extends GetxController {
  final GetDocumentsUseCase getDocumentsUseCase;
  final GetMyTasksUseCase getMyTasksUseCase;
  final UploadNewVersionUseCase uploadNewVersionUseCase;
  final SubmitForReviewUseCase submitForReviewUseCase;
  final JoinByCodeUseCase joinByCodeUseCase;

  DocumentController({
    required this.getDocumentsUseCase,
    required this.getMyTasksUseCase,
    required this.uploadNewVersionUseCase,
    required this.submitForReviewUseCase,
    required this.joinByCodeUseCase,
  });

  final RxBool isLoading = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxList<DocumentEntity> documents = <DocumentEntity>[].obs;
  final RxList<TaskItemEntity> tasks = <TaskItemEntity>[].obs;
  final RxString searchQuery = ''.obs;
  final Rxn<DocumentStatus> selectedFilter = Rxn<DocumentStatus>();

  @override
  void onInit() {
    super.onInit();
    loadAll();
  }

  Future<void> loadAll() async {
    isLoading.value = true;
    final d = await getDocumentsUseCase();
    final t = await getMyTasksUseCase();
    d.fold((_) {}, documents.assignAll);
    t.fold((_) {}, tasks.assignAll);
    isLoading.value = false;
  }

  List<DocumentEntity> get filteredDocuments => documents.where((doc) {
        final matchStatus =
            selectedFilter.value == null || doc.status == selectedFilter.value;
        final q = searchQuery.value.trim().toLowerCase();
        final matchQ = q.isEmpty ||
            doc.title.toLowerCase().contains(q) ||
            doc.code.toLowerCase().contains(q) ||
            doc.templateName.toLowerCase().contains(q) ||
            doc.unitName.toLowerCase().contains(q);
        return matchStatus && matchQ;
      }).toList();

  DocumentEntity? findById(String id) =>
      documents.firstWhereOrNull((d) => d.id == id);

  Future<bool> uploadVersion({
    required String documentId,
    required String fileName,
    required String notes,
  }) async {
    isSubmitting.value = true;
    final res = await uploadNewVersionUseCase(
      documentId: documentId,
      fileName: fileName,
      notes: notes,
    );
    isSubmitting.value = false;
    return res.fold(
      (err) {
        AppToast.error(err.message);
        return false;
      },
      (ver) {
        final idx = documents.indexWhere((d) => d.id == documentId);
        if (idx != -1) {
          final cur = documents[idx];
          documents[idx] = cur.copyWith(
            currentVersion: ver.versionNumber,
            versions: [ver, ...cur.versions],
            activityLogs: [
              ActivityLogEntity(
                id: 'act-${DateTime.now().millisecondsSinceEpoch}',
                actorName: ver.uploadedBy,
                actionTitle: 'VERSION_UPLOADED (${ver.versionNumber})',
                timestamp: ver.uploadedAt,
                details: ver.notes,
              ),
              ...cur.activityLogs,
            ],
          );
        }
        AppToast.success('upload_success'.tr);
        return true;
      },
    );
  }

  Future<bool> submitDocumentForReview(String documentId) async {
    isSubmitting.value = true;
    final res = await submitForReviewUseCase(documentId);
    isSubmitting.value = false;
    return res.fold(
      (err) {
        AppToast.error(err.message);
        return false;
      },
      (_) {
        final idx = documents.indexWhere((d) => d.id == documentId);
        if (idx != -1) {
          final cur = documents[idx];
          documents[idx] = cur.copyWith(
            status: DocumentStatus.underReview,
            nextAction: 'تقييم النسخة المجمدة وإصدار القرار',
            responsibleParty: 'لجنة التقييم المخوّلة',
            activityLogs: [
              ActivityLogEntity(
                id: 'sub-${DateTime.now().millisecondsSinceEpoch}',
                actorName: 'مهند هشام الحجة',
                actionTitle: 'FREEZE_AND_SUBMIT',
                timestamp: '2026-12-17 16:15',
                details: 'إنشاء نسخة مجمدة (Frozen Submission) وإحالتها للمراجعة.',
              ),
              ...cur.activityLogs,
            ],
          );
        }
        AppToast.success('submit_success'.tr);
        return true;
      },
    );
  }

  Future<bool> joinWithCode(String code) async {
    isSubmitting.value = true;
    final res = await joinByCodeUseCase(code);
    isSubmitting.value = false;
    return res.fold(
      (err) {
        AppToast.error(err.message);
        return false;
      },
      (_) {
        AppToast.success('join_success'.tr);
        return true;
      },
    );
  }
}
