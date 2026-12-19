import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exceptions.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/document_entities.dart';

abstract class DocumentRemoteDataSource {
  Future<List<DocumentEntity>> getDocuments();
  Future<List<TaskItemEntity>> getMyTasks();
  Future<DocumentVersionEntity> uploadNewVersion({
    required String documentId,
    required String fileName,
    required String notes,
  });
  Future<void> submitForReview(String documentId);
  Future<void> joinByCode(String code);
}

class DocumentRemoteDataSourceImpl implements DocumentRemoteDataSource {
  // ignore: unused_field
  final ApiClient _apiClient;
  final bool useMockMode;

  DocumentRemoteDataSourceImpl(this._apiClient, {this.useMockMode = true});

  @override
  Future<List<DocumentEntity>> getDocuments() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      DocumentEntity(
        id: 'doc-01',
        code: 'MTHQ-014',
        title: 'مقترح مشروع التخرج — منصة ميثاق الذكية',
        templateName: 'قالب مقترح مشروع تخرج',
        unitName: 'كلية الهندسة المعلوماتية',
        currentVersion: 'v2.0',
        status: DocumentStatus.underReview,
        nextAction: 'تقييم النسخة المجمدة وإصدار القرار',
        responsibleParty: 'م. نور الحكيم',
        progress: 1.0,
        updatedAt: '2026-12-16 14:20',
        supportsExternalUpload: true,
        sections: [
          DocumentSectionEntity(
            id: 's1',
            title: '01 / توصيف المشكلة والأهداف',
            assigneeName: 'بلال وائل عناية',
            isCompleted: true,
            contentSnippet:
                'معالجة تشتت الملفات وتضارب النسخ عبر منصة مؤسسية موحدة لإدارة دورة حياة المستندات.',
          ),
          DocumentSectionEntity(
            id: 's2',
            title: '02 / معمارية النظام وعزل المؤسسات',
            assigneeName: 'نور حسن صالح',
            isCompleted: true,
            contentSnippet:
                'تطبيق عزل Multi-Tenancy عبر tenant_id على مستوى قاعدة البيانات والتخزين السحابي.',
          ),
          DocumentSectionEntity(
            id: 's3',
            title: '03 / تطبيق الهاتف وتكامل الإشعارات (FCM)',
            assigneeName: 'مهند هشام الحجة',
            isCompleted: true,
            contentSnippet:
                'تطبيق Flutter ببنية Clean Architecture لمتابعة المهام والمراجعات السريعة.',
          ),
        ],
        versions: [
          DocumentVersionEntity(
            id: 'v2',
            versionNumber: 'v2.0',
            uploadedBy: 'بلال وائل عناية',
            uploadedAt: '2026-12-16 14:20',
            fileName: 'Mithaq_Proposal_v2_Frozen.pdf',
            fileSize: '2.4 MB',
            notes: 'النسخة المجمدة بعد استكمال مخططات التتابع والـ SRS.',
            isFrozen: true,
            sha256Short: '8f4e2a9c1b',
          ),
          DocumentVersionEntity(
            id: 'v1',
            versionNumber: 'v1.0',
            uploadedBy: 'مهند هشام الحجة',
            uploadedAt: '2026-12-10 09:45',
            fileName: 'Mithaq_Proposal_v1_Draft.docx',
            fileSize: '1.9 MB',
            notes: 'المسودة الأولية لجمع ملاحظات الفريق.',
            isFrozen: false,
            sha256Short: '3d91c04a7e',
          ),
        ],
        activityLogs: [
          ActivityLogEntity(
            id: 'a1',
            actorName: 'بلال وائل عناية',
            actionTitle: 'FREEZE_AND_SUBMIT',
            timestamp: '2026-12-16 14:20',
            details: 'اجتاز المستند فحص الاكتمال وأُحيل للجنة التقييم.',
          ),
          ActivityLogEntity(
            id: 'a2',
            actorName: 'مهند هشام الحجة',
            actionTitle: 'SECTION_UPDATED',
            timestamp: '2026-12-15 18:05',
            details: 'استكمال متطلبات تطبيق Flutter وتكامل FCM.',
          ),
        ],
      ),
      DocumentEntity(
        id: 'doc-02',
        code: 'MTHQ-019',
        title: 'طلب شراء خوادم محلية لخدمة NLP',
        templateName: 'طلب شراء واعتماد ميزانية',
        unitName: 'إدارة تقنية المعلومات',
        currentVersion: 'v1.2',
        status: DocumentStatus.changesRequested,
        nextAction: 'إرفاق عرض السعر الثاني وتعديل الجدول المالي',
        responsibleParty: 'مهند هشام الحجة',
        progress: 0.78,
        updatedAt: '2026-12-15 16:40',
        supportsExternalUpload: true,
        sections: [
          DocumentSectionEntity(
            id: 's21',
            title: '01 / المواصفات الفنية للخادم المحلي',
            assigneeName: 'مهند هشام الحجة',
            isCompleted: true,
            contentSnippet:
                'ذاكرة 64GB RAM لتشغيل نماذج Sentence Transformers والتلخيص محلياً.',
          ),
          DocumentSectionEntity(
            id: 's22',
            title: '02 / عروض الأسعار والمقارنة المالية',
            assigneeName: 'نور حسن صالح',
            isCompleted: false,
            contentSnippet:
                'مطلوب إرفاق عرض سعر ثانٍ معتمد بناءً على ملاحظة المقيّم المالي.',
          ),
        ],
        versions: [
          DocumentVersionEntity(
            id: 'v12',
            versionNumber: 'v1.2',
            uploadedBy: 'نور حسن صالح',
            uploadedAt: '2026-12-14 11:15',
            fileName: 'Purchase_Request_Servers_v1.2.pdf',
            fileSize: '1.1 MB',
            notes: 'تحديث مواصفات الذاكرة والمعالج.',
            isFrozen: true,
            sha256Short: '7a2b5e11df',
          ),
        ],
        activityLogs: [
          ActivityLogEntity(
            id: 'a21',
            actorName: 'مدير الشؤون المالية',
            actionTitle: 'CHANGES_REQUESTED',
            timestamp: '2026-12-15 16:40',
            details: 'يرجى إرفاق عرض سعر ثانٍ معتمد لتأكيد المقارنة السعرية.',
          ),
        ],
      ),
      DocumentEntity(
        id: 'doc-03',
        code: 'MTHQ-008',
        title: 'وثيقة مواصفات المتطلبات (SRS V4)',
        templateName: 'وثيقة مواصفات برمجية IEEE',
        unitName: 'كلية الهندسة المعلوماتية',
        currentVersion: 'v4.0',
        status: DocumentStatus.approved,
        nextAction: 'مثبّت في الأرشيف المؤسسي المعتمد',
        responsibleParty: 'الأرشيف الرسمي',
        progress: 1.0,
        updatedAt: '2026-12-11 13:30',
        supportsExternalUpload: false,
        sections: [
          DocumentSectionEntity(
            id: 's31',
            title: '01 / الفصول المعتمدة (1–6)',
            assigneeName: 'فريق ميثاق',
            isCompleted: true,
            contentSnippet: 'النسخة النهائية المدققة وفق قالب IEEE 830.',
          ),
        ],
        versions: [
          DocumentVersionEntity(
            id: 'v40',
            versionNumber: 'v4.0',
            uploadedBy: 'فريق ميثاق',
            uploadedAt: '2026-12-11 10:00',
            fileName: 'SRS_Mithaq_V4_Final.pdf',
            fileSize: '3.2 MB',
            notes: 'النسخة النهائية المعتمدة للنشر والأرشفة.',
            isFrozen: true,
            sha256Short: 'a1c90fe52a',
          ),
        ],
        activityLogs: [
          ActivityLogEntity(
            id: 'a31',
            actorName: 'م. نور الحكيم',
            actionTitle: 'APPROVED_AND_ARCHIVED',
            timestamp: '2026-12-11 13:30',
            details: 'تم الاعتماد النهائي وتثبيت البصمة الرقمية للوثيقة.',
          ),
        ],
      ),
      DocumentEntity(
        id: 'doc-04',
        code: 'MTHQ-023',
        title: 'خطة اختبارات التكامل وضمان الجودة (QA)',
        templateName: 'تقرير اختبار وضمان جودة',
        unitName: 'كلية الهندسة المعلوماتية',
        currentVersion: 'v0.9',
        status: DocumentStatus.draft,
        nextAction: 'استكمال حالات اختبار العزل والإرسال للمراجعة',
        responsibleParty: 'مهند هشام الحجة',
        progress: 0.65,
        updatedAt: '2026-12-17 13:40',
        supportsExternalUpload: true,
        sections: [
          DocumentSectionEntity(
            id: 's41',
            title: '01 / حالات اختبار المصادقة وRBAC',
            assigneeName: 'مهند هشام الحجة',
            isCompleted: true,
            contentSnippet: 'اختبار Laravel Middleware وPolicies وعزل tenant_id.',
          ),
          DocumentSectionEntity(
            id: 's42',
            title: '02 / اختبارات دقة التشابه الدلالي المحلي',
            assigneeName: 'بلال وائل عناية',
            isCompleted: false,
            contentSnippet: 'بانتظار معايرة عتبة التنبيه (TBD-01).',
          ),
        ],
        versions: [],
        activityLogs: [
          ActivityLogEntity(
            id: 'a41',
            actorName: 'مهند هشام الحجة',
            actionTitle: 'DRAFT_SAVED',
            timestamp: '2026-12-17 13:40',
            details: 'إضافة جدول حالات اختبار تطبيق Flutter.',
          ),
        ],
      ),
    ];
  }

  @override
  Future<List<TaskItemEntity>> getMyTasks() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return const [
      TaskItemEntity(
        id: 't-01',
        documentId: 'doc-02',
        documentCode: 'MTHQ-019',
        documentTitle: 'طلب شراء خوادم محلية لخدمة NLP',
        sectionTitle: 'تحديث الجدول المالي وإرفاق عرض السعر البديل',
        dueDate: '2026-12-18',
        documentStatus: DocumentStatus.changesRequested,
        isCompleted: false,
      ),
      TaskItemEntity(
        id: 't-02',
        documentId: 'doc-04',
        documentCode: 'MTHQ-023',
        documentTitle: 'خطة اختبارات التكامل وضمان الجودة (QA)',
        sectionTitle: 'توثيق حالات اختبار إشعارات FCM والعزل',
        dueDate: '2026-12-20',
        documentStatus: DocumentStatus.draft,
        isCompleted: false,
      ),
      TaskItemEntity(
        id: 't-03',
        documentId: 'doc-01',
        documentCode: 'MTHQ-014',
        documentTitle: 'مقترح مشروع التخرج — منصة ميثاق الذكية',
        sectionTitle: 'قسم تطبيق الهاتف وتكامل الإشعارات (FCM)',
        dueDate: 'DONE',
        documentStatus: DocumentStatus.underReview,
        isCompleted: true,
      ),
    ];
  }

  @override
  Future<DocumentVersionEntity> uploadNewVersion({
    required String documentId,
    required String fileName,
    required String notes,
  }) async {
    await Future.delayed(const Duration(milliseconds: 650));
    return DocumentVersionEntity(
      id: 'v-${DateTime.now().millisecondsSinceEpoch}',
      versionNumber: 'v1.3',
      uploadedBy: 'مهند هشام الحجة',
      uploadedAt: '2026-12-17 16:15',
      fileName: fileName,
      fileSize: '1.6 MB',
      notes: notes.isEmpty ? 'رفع إصدار محدث عبر تطبيق الهاتف' : notes,
      isFrozen: false,
      sha256Short: 'c4e81d9b2f',
    );
  }

  @override
  Future<void> submitForReview(String documentId) async {
    await Future.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<void> joinByCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 550));
    if (code.trim().length < 4) {
      throw ApiException('رمز الدعوة غير صالح أو منتهي الصلاحية');
    }
  }
}
