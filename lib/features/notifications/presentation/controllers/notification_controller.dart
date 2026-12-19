import 'package:get/get.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/usecases/notification_usecases.dart';

class NotificationController extends GetxController {
  final GetNotificationsUseCase getNotificationsUseCase;
  final MarkNotificationReadUseCase markReadUseCase;
  final MarkAllNotificationsReadUseCase markAllReadUseCase;

  NotificationController({
    required this.getNotificationsUseCase,
    required this.markReadUseCase,
    required this.markAllReadUseCase,
  });

  final RxList<NotificationEntity> notifications = <NotificationEntity>[].obs;
  final RxBool unreadOnly = false.obs;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<NotificationEntity> get filtered => unreadOnly.value
      ? notifications.where((n) => !n.isRead).toList()
      : notifications;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    final res = await getNotificationsUseCase();
    res.fold((_) {}, notifications.assignAll);
  }

  Future<void> openNotification(NotificationEntity item) async {
    final idx = notifications.indexWhere((n) => n.id == item.id);
    if (idx != -1 && !item.isRead) {
      notifications[idx] = item.copyWith(isRead: true);
      await markReadUseCase(item.id);
    }
    Get.toNamed(item.targetRoute, arguments: item.targetId);
  }

  Future<void> markAllAsRead() async {
    notifications.assignAll(
      notifications.map((n) => n.copyWith(isRead: true)).toList(),
    );
    await markAllReadUseCase();
  }
}
