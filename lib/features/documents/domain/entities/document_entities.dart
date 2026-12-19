import '../../../../core/widgets/status_badge.dart';

class DocumentSectionEntity {
  final String id;
  final String title;
  final String assigneeName;
  final bool isCompleted;
  final String contentSnippet;

  const DocumentSectionEntity({
    required this.id,
    required this.title,
    required this.assigneeName,
    required this.isCompleted,
    required this.contentSnippet,
  });
}

class DocumentVersionEntity {
  final String id;
  final String versionNumber;
  final String uploadedBy;
  final String uploadedAt;
  final String fileName;
  final String fileSize;
  final String notes;
  final bool isFrozen;
  final String sha256Short;

  const DocumentVersionEntity({
    required this.id,
    required this.versionNumber,
    required this.uploadedBy,
    required this.uploadedAt,
    required this.fileName,
    required this.fileSize,
    required this.notes,
    required this.isFrozen,
    required this.sha256Short,
  });
}

class ActivityLogEntity {
  final String id;
  final String actorName;
  final String actionTitle;
  final String timestamp;
  final String details;

  const ActivityLogEntity({
    required this.id,
    required this.actorName,
    required this.actionTitle,
    required this.timestamp,
    required this.details,
  });
}

class DocumentEntity {
  final String id;
  final String code;
  final String title;
  final String templateName;
  final String unitName;
  final String currentVersion;
  final DocumentStatus status;
  final String nextAction;
  final String responsibleParty;
  final double progress;
  final String updatedAt;
  final bool supportsExternalUpload;
  final List<DocumentSectionEntity> sections;
  final List<DocumentVersionEntity> versions;
  final List<ActivityLogEntity> activityLogs;

  const DocumentEntity({
    required this.id,
    required this.code,
    required this.title,
    required this.templateName,
    required this.unitName,
    required this.currentVersion,
    required this.status,
    required this.nextAction,
    required this.responsibleParty,
    required this.progress,
    required this.updatedAt,
    required this.supportsExternalUpload,
    required this.sections,
    required this.versions,
    required this.activityLogs,
  });

  DocumentEntity copyWith({
    String? currentVersion,
    DocumentStatus? status,
    String? nextAction,
    String? responsibleParty,
    List<DocumentVersionEntity>? versions,
    List<ActivityLogEntity>? activityLogs,
  }) =>
      DocumentEntity(
        id: id,
        code: code,
        title: title,
        templateName: templateName,
        unitName: unitName,
        currentVersion: currentVersion ?? this.currentVersion,
        status: status ?? this.status,
        nextAction: nextAction ?? this.nextAction,
        responsibleParty: responsibleParty ?? this.responsibleParty,
        progress: progress,
        updatedAt: updatedAt,
        supportsExternalUpload: supportsExternalUpload,
        sections: sections,
        versions: versions ?? this.versions,
        activityLogs: activityLogs ?? this.activityLogs,
      );
}

class TaskItemEntity {
  final String id;
  final String documentId;
  final String documentCode;
  final String documentTitle;
  final String sectionTitle;
  final String dueDate;
  final DocumentStatus documentStatus;
  final bool isCompleted;

  const TaskItemEntity({
    required this.id,
    required this.documentId,
    required this.documentCode,
    required this.documentTitle,
    required this.sectionTitle,
    required this.dueDate,
    required this.documentStatus,
    required this.isCompleted,
  });
}
