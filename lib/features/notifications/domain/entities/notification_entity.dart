class NotificationEntity {
  final String id;
  final String title;
  final String body;
  final String type;
  final String targetRoute;
  final String targetId;
  final String createdAt;
  final bool isRead;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.targetRoute,
    required this.targetId,
    required this.createdAt,
    required this.isRead,
  });

  NotificationEntity copyWith({bool? isRead}) => NotificationEntity(
        id: id,
        title: title,
        body: body,
        type: type,
        targetRoute: targetRoute,
        targetId: targetId,
        createdAt: createdAt,
        isRead: isRead ?? this.isRead,
      );
}
