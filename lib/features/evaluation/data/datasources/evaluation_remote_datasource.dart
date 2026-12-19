import '../../../../core/network/api_client.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/evaluation_entities.dart';

abstract class EvaluationRemoteDataSource {
  Future<List<EvaluationSubmissionEntity>> getAssignedReviews();
  Future<void> saveReviewProgress(
      String evaluationId, List<ReviewNoteEntity> notes);
  Future<void> submitDecision({
    required String evaluationId,
    required String decision,
    required String comment,
  });
  Future<List<SimilarityMatchEntity>> runSemanticSimilarity(
      String evaluationId);
  Future<SummaryResultEntity> generateExecutiveSummary(String evaluationId);
}

class EvaluationRemoteDataSourceImpl implements EvaluationRemoteDataSource {
  // ignore: unused_field
  final ApiClient _apiClient;
  final bool useMockMode;

  EvaluationRemoteDataSourceImpl(this._apiClient, {this.useMockMode = true});

  @override
  Future<List<EvaluationSubmissionEntity>> getAssignedReviews() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      EvaluationSubmissionEntity(
        id: 'eval-01',
        code: 'MTHQ-014',
        documentId: 'doc-01',
        title: 'مقترح مشروع التخرج — منصة ميثاق الذكية',
        versionNumber: 'v2.0',
        previousVersionNumber: 'v1.0',
        submittedBy: 'بلال وائل عناية',
        submittedAt: '2026-12-16 14:20',
        unitName: 'كلية الهندسة المعلوماتية',
        templateName: 'قالب مقترح مشروع تخرج',
        canApproveFinal: true,
        status: DocumentStatus.underReview,
        pdfFileName: 'Mithaq_Proposal_v2_Frozen.pdf',
        contentParagraphs: [
          'تهدف منصة «ميثاق» إلى أتمتة دورة حياة المستندات الأكاديمية والإدارية ضمن بيئات معزولة لكل مؤسسة (Multi-Tenant Workspaces)، بدءاً من التهيئة والقوالب وحتى الاعتماد والأرشفة.',
          'يعتمد النظام معمارية موزعة تفصل بين واجهة الويب (Next.js) وتطبيق الهاتف (Flutter) والواجهة الخلفية (Laravel API) وخدمة معالجة اللغة الطبيعية المحلية (Python/FastAPI).',
          'تُنفّذ عمليات استخراج النصوص (PyMuPDF / python-docx) وحساب التشابه الدلالي (Sentence Transformers) والتلخيص التنفيذي محلياً بالكامل دون إرسال أي بيانات لمزود خارجي.',
        ],
        diffLines: [
          DiffLineEntity(
            lineNo: 14,
            type: 'unchanged',
            text: 'تعتمد المنصة على Laravel API وMySQL وتخزين Supabase Storage المعزول.',
          ),
          DiffLineEntity(
            lineNo: 15,
            type: 'removed',
            text: 'استخدام واجهة سحابية خارجية لتلخيص المستندات وتحليل التشابه الدلالي.',
          ),
          DiffLineEntity(
            lineNo: 16,
            type: 'added',
            text: 'تشغيل خدمات الذكاء الاصطناعي محلياً عبر Python/FastAPI وSentence Transformers لضمان سيادة البيانات.',
          ),
          DiffLineEntity(
            lineNo: 17,
            type: 'added',
            text: 'إضافة مسار تفعيل الحساب المدعو وإعادة تعيين كلمة المرور مع تطبيق Flutter للإشعارات والمراجعة السريعة.',
          ),
        ],
        notes: [
          ReviewNoteEntity(
            id: 'n1',
            sectionTitle: '02 / معمارية النظام',
            note: 'اعتماد التشغيل المحلي للـ NLP نقطة قوة ممتازة لأمن البيانات.',
            createdAt: '2026-12-16 15:10',
          ),
        ],
      ),
      EvaluationSubmissionEntity(
        id: 'eval-02',
        code: 'MTHQ-021',
        documentId: 'doc-05',
        title: 'مقترح نظام ذكي لجدولة القاعات الامتحانية',
        versionNumber: 'v1.0',
        previousVersionNumber: '',
        submittedBy: 'فريق السنة الخامسة — ب',
        submittedAt: '2026-12-15 11:05',
        unitName: 'كلية الهندسة المعلوماتية',
        templateName: 'قالب مقترح مشروع تخرج',
        canApproveFinal: false,
        status: DocumentStatus.underReview,
        pdfFileName: 'Exam_Scheduler_Proposal_v1.pdf',
        contentParagraphs: [
          'يقترح المشروع استخدام خوارزميات التحسين الجينية لتوليد جداول امتحانية خالية من التعارضات للطلاب والمراقبين.',
          'يوفر النظام تقارير توزيع القاعات آلياً وتصديرها بصيغة PDF.',
        ],
        diffLines: [],
        notes: [],
      ),
    ];
  }

  @override
  Future<void> saveReviewProgress(
      String evaluationId, List<ReviewNoteEntity> notes) async {
    await Future.delayed(const Duration(milliseconds: 450));
  }

  @override
  Future<void> submitDecision({
    required String evaluationId,
    required String decision,
    required String comment,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<List<SimilarityMatchEntity>> runSemanticSimilarity(
      String evaluationId) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    return const [
      SimilarityMatchEntity(
        documentTitle: 'نظام أرشفة إلكترونية وتتبع المعاملات الإدارية',
        unitName: 'كلية الهندسة المعلوماتية',
        year: '2025',
        similarityScore: 0.42,
        overlappingThemes: [
          'تتبع مسارات الموافقات الإدارية',
          'إدارة صلاحيات المستخدمين (RBAC)',
        ],
      ),
      SimilarityMatchEntity(
        documentTitle: 'منصة تحليل التشابه النصي للمقالات العربية',
        unitName: 'كلية الهندسة المعلوماتية',
        year: '2024',
        similarityScore: 0.31,
        overlappingThemes: [
          'استخدام Sentence Transformers للنصوص العربية',
          'التمثيل الشعاعي للمستندات',
        ],
      ),
    ];
  }

  @override
  Future<SummaryResultEntity> generateExecutiveSummary(
      String evaluationId) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    return const SummaryResultEntity(
      mainIdea:
          'منصة مؤسسية مرنة متعددة المستأجرين لإدارة دورة حياة المستندات والسجلات مع تتبع الإصدارات وخدمات ذكاء اصطناعي محلية.',
      objectives:
          'القضاء على تضارب النسخ، توحيد القوالب ومسارات الاعتماد، وضمان خصوصية الوثائق عبر تشغيل نماذج NLP محلياً.',
      methodology:
          'معمارية خدمية موزعة (Next.js + Flutter + Laravel + Python/FastAPI) مع التحقق عبر حالتي دراسة أكاديمية وإدارية.',
      keyTakeaways: [
        'عزل كامل لبيانات المؤسسات عبر tenant_id على مستوى قاعدة البيانات والتخزين.',
        'تجميد النسخ المرسلة للمراجعة (Frozen Submissions) مع مقارنة بصرية للفروقات.',
        'خدمات التشابه الدلالي والتلخيص اختيارية واسترشادية بالكامل وتعمل محلياً.',
      ],
      generatedAt: '2026-12-17 16:15 • Local NLP',
    );
  }
}
