import '../../../../core/widgets/status_badge.dart';

class DiffLineEntity {
  final int lineNo;
  final String type; // added, removed, unchanged
  final String text;
  const DiffLineEntity({
    required this.lineNo,
    required this.type,
    required this.text,
  });
}

class ReviewNoteEntity {
  final String id;
  final String sectionTitle;
  final String note;
  final String createdAt;

  const ReviewNoteEntity({
    required this.id,
    required this.sectionTitle,
    required this.note,
    required this.createdAt,
  });
}

class SimilarityMatchEntity {
  final String documentTitle;
  final String unitName;
  final String year;
  final double similarityScore;
  final List<String> overlappingThemes;

  const SimilarityMatchEntity({
    required this.documentTitle,
    required this.unitName,
    required this.year,
    required this.similarityScore,
    required this.overlappingThemes,
  });
}

class SummaryResultEntity {
  final String mainIdea;
  final String objectives;
  final String methodology;
  final List<String> keyTakeaways;
  final String generatedAt;

  const SummaryResultEntity({
    required this.mainIdea,
    required this.objectives,
    required this.methodology,
    required this.keyTakeaways,
    required this.generatedAt,
  });
}

class EvaluationSubmissionEntity {
  final String id;
  final String code;
  final String documentId;
  final String title;
  final String versionNumber;
  final String previousVersionNumber;
  final String submittedBy;
  final String submittedAt;
  final String unitName;
  final String templateName;
  final bool canApproveFinal;
  final DocumentStatus status;
  final String pdfFileName;
  final List<String> contentParagraphs;
  final List<DiffLineEntity> diffLines;
  final List<ReviewNoteEntity> notes;

  const EvaluationSubmissionEntity({
    required this.id,
    required this.code,
    required this.documentId,
    required this.title,
    required this.versionNumber,
    required this.previousVersionNumber,
    required this.submittedBy,
    required this.submittedAt,
    required this.unitName,
    required this.templateName,
    required this.canApproveFinal,
    required this.status,
    required this.pdfFileName,
    required this.contentParagraphs,
    required this.diffLines,
    required this.notes,
  });

  EvaluationSubmissionEntity copyWith({
    DocumentStatus? status,
    List<ReviewNoteEntity>? notes,
  }) =>
      EvaluationSubmissionEntity(
        id: id,
        code: code,
        documentId: documentId,
        title: title,
        versionNumber: versionNumber,
        previousVersionNumber: previousVersionNumber,
        submittedBy: submittedBy,
        submittedAt: submittedAt,
        unitName: unitName,
        templateName: templateName,
        canApproveFinal: canApproveFinal,
        status: status ?? this.status,
        pdfFileName: pdfFileName,
        contentParagraphs: contentParagraphs,
        diffLines: diffLines,
        notes: notes ?? this.notes,
      );
}
