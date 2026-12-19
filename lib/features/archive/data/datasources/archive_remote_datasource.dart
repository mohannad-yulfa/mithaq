import '../../domain/entities/archive_item_entity.dart';

abstract class ArchiveRemoteDataSource {
  Future<List<ArchiveItemEntity>> getArchiveItems();
}

class ArchiveRemoteDataSourceImpl implements ArchiveRemoteDataSource {
  @override
  Future<List<ArchiveItemEntity>> getArchiveItems() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      ArchiveItemEntity(
        id: 'arch-01',
        code: 'MTHQ-008',
        title: 'وثيقة مواصفات متطلبات البرمجيات — منصة ميثاق (SRS V4)',
        unitName: 'كلية الهندسة المعلوماتية',
        templateName: 'وثيقة مواصفات IEEE',
        approvedVersion: 'v4.0',
        approvedDate: '2026-12-11',
        approvedBy: 'م. نور الحكيم',
        sha256Short: 'a1c90fe52a',
      ),
      ArchiveItemEntity(
        id: 'arch-02',
        code: 'MTHQ-004',
        title: 'سياسة أمن المعلومات وعزل بيانات المستأجرين',
        unitName: 'إدارة تقنية المعلومات',
        templateName: 'وثيقة سياسات وإجراءات',
        approvedVersion: 'v2.1',
        approvedDate: '2026-11-28',
        approvedBy: 'عمادة الكلية',
        sha256Short: 'f4b82c19a0',
      ),
      ArchiveItemEntity(
        id: 'arch-03',
        code: 'MTHQ-002',
        title: 'اعتماد ميزانية تجهيز مخبر الذكاء الاصطناعي',
        unitName: 'الشؤون المالية والإدارية',
        templateName: 'طلب شراء واعتماد ميزانية',
        approvedVersion: 'v1.4',
        approvedDate: '2026-10-19',
        approvedBy: 'رئاسة الجامعة',
        sha256Short: '9e02d177c4',
      ),
    ];
  }
}
