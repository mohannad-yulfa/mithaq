import '../../../../core/routes/app_routes.dart';
import '../../domain/entities/notification_entity.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationEntity>> getNotifications();
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  @override
  Future<List<NotificationEntity>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return const [
      NotificationEntity(
        id: 'not-1',
        title: 'تكليف بتقييم نسخة مجمدة جديدة',
        body: 'أُسندت «MTHQ-014 • مقترح مشروع التخرج (v2.0)» إليك للتقييم.',
        type: 'review',
        targetRoute: AppRoutes.reviewSubmission,
        targetId: 'eval-01',
        createdAt: '15m ago',
        isRead: false,
      ),
      NotificationEntity(
        id: 'not-2',
        title: 'مطلوب تعديلات (Action Required)',
        body: 'طلب المقيّم إرفاق عرض سعر ثانٍ في «MTHQ-019 • طلب شراء خوادم NLP».',
        type: 'changes',
        targetRoute: AppRoutes.documentDetails,
        targetId: 'doc-02',
        createdAt: '3h ago',
        isRead: false,
      ),
      NotificationEntity(
        id: 'not-3',
        title: 'تم اعتماد ونشر المستند في الأرشيف',
        body: 'تم تثبيت «MTHQ-008 • وثيقة SRS V4» في الأرشيف المؤسسي.',
        type: 'approved',
        targetRoute: AppRoutes.documentDetails,
        targetId: 'doc-03',
        createdAt: '2026-12-11',
        isRead: true,
      ),
    ];
  }

  @override
  Future<void> markAsRead(String id) async {}

  @override
  Future<void> markAllAsRead() async {}
}
