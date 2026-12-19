
import 'inspection_enums.dart';
import 'inspection_result.dart';

class CarInspectionModel {
  final String id;

  final DateTime createdAt;

  final Map<InspectionSection, InspectionResult> sections;

  const CarInspectionModel({
    required this.id,
    required this.createdAt,
    required this.sections,
  });

  // Create an empty inspection with all five sections.
  factory CarInspectionModel.empty({
    required String id,
    DateTime? createdAt,
  }) {
    return CarInspectionModel(
      id: id,
      createdAt: createdAt ?? DateTime.now(),
      sections: {
        for (final section in InspectionSection.values)
          section: InspectionResult(section: section),
      },
    );
  }

  // Get a specific section result.
  InspectionResult getSection(InspectionSection section) {
    return sections[section] ??
        InspectionResult(section: section);
  }

  // Total evaluated parts.
  int get completedPartsCount {
    return sections.entries.fold<int>(
      0,
          (total, entry) =>
      total + entry.value.completedPartsCount,
    );
  }

  // Overall inspection progress.
  double get progress {
    return completedPartsCount / InspectionPart.values.length;
  }

  // Overall car condition score.
  int? get overallScore {
    final evaluatedScores = sections.entries
        .expand(
          (sectionEntry) => sectionEntry.value.partsConditions.entries
          .where(
            (entry) => entry.key.section == sectionEntry.key,
      )
          .map((entry) => entry.value.score),
    )
        .toList();

    if (evaluatedScores.isEmpty) return null;

    final totalScore = evaluatedScores.fold<int>(
      0,
          (sum, score) => sum + score,
    );

    return (totalScore / evaluatedScores.length).round();
  }

  bool get isComplete =>
      completedPartsCount == InspectionPart.values.length;

  CarInspectionModel copyWith({
    Map<InspectionSection, InspectionResult>? sections,
  }) {
    return CarInspectionModel(
      id: id,
      createdAt: createdAt,
      sections: sections ?? this.sections,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'sections': {
        for (final entry in sections.entries)
          entry.key.name: entry.value.toMap(),
      },
    };
  }

  factory CarInspectionModel.fromMap(
      Map<String, dynamic> map,
      ) {
    final sections = <InspectionSection, InspectionResult>{};

    final rawSections = map['sections'];

    for (final section in InspectionSection.values) {
      final rawResult = rawSections is Map
          ? rawSections[section.name]
          : null;

      if (rawResult is Map) {
        final result = InspectionResult.fromMap(
          Map<String, dynamic>.from(rawResult),
        );

        sections[section] = result.section == section
            ? result
            : InspectionResult(section: section);
      } else {
        sections[section] = InspectionResult(
          section: section,
        );
      }
    }

    return CarInspectionModel(
      id: map['id']?.toString() ?? '',
      createdAt: DateTime.tryParse(
        map['createdAt']?.toString() ?? '',
      ) ??
          DateTime.now(),
      sections: sections,
    );
  }
}
