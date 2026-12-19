class ArchiveItemEntity {
  final String id;
  final String code;
  final String title;
  final String unitName;
  final String templateName;
  final String approvedVersion;
  final String approvedDate;
  final String approvedBy;
  final String sha256Short;

  const ArchiveItemEntity({
    required this.id,
    required this.code,
    required this.title,
    required this.unitName,
    required this.templateName,
    required this.approvedVersion,
    required this.approvedDate,
    required this.approvedBy,
    required this.sha256Short,
  });
}
