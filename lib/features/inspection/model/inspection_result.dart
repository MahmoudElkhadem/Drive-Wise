
import 'inspection_enums.dart';

class InspectionResult {
  final InspectionSection section;

  final Map<InspectionPart, InspectionCondition>
  partsConditions;

  final String? imagePath;

  final String notes;

  const InspectionResult({
    required this.section,
    this.partsConditions = const {},
    this.imagePath,
    this.notes = '',
  });

  // Number of evaluated parts in this section.
  int get completedPartsCount {
    return partsConditions.keys
        .where((part) => part.section == section)
        .length;
  }

  // Section score based on evaluated parts only.
  int? get score {
    final evaluated = partsConditions.entries
        .where((entry) => entry.key.section == section)
        .toList();

    if (evaluated.isEmpty) return null;

    final totalScore = evaluated.fold<int>(
      0,
          (sum, entry) => sum + entry.value.score,
    );

    return (totalScore / evaluated.length).round();
  }

  InspectionResult copyWith({
    Map<InspectionPart, InspectionCondition>? partsConditions,
    String? imagePath,
    String? notes,
  }) {
    return InspectionResult(
      section: section,
      partsConditions: partsConditions ?? this.partsConditions,
      imagePath: imagePath ?? this.imagePath,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'section': section.name,
      'partsConditions': {
        for (final entry in partsConditions.entries)
          entry.key.name: entry.value.name,
      },
      'imagePath': imagePath,
      'notes': notes,
    };
  }

  factory InspectionResult.fromMap(
      Map<String, dynamic> map,
      ) {
    final sectionName = map['section']?.toString();

    final section = InspectionSection.values.firstWhere(
          (item) => item.name == sectionName,
      orElse: () => throw FormatException(
        'Invalid inspection section: $sectionName',
      ),
    );

    final conditions = <InspectionPart, InspectionCondition>{};

    final rawConditions = map['partsConditions'];

    if (rawConditions is Map) {
      for (final entry in rawConditions.entries) {
        final part = InspectionPart.fromName(
          entry.key.toString(),
        );

        final condition = InspectionCondition.fromName(
          entry.value?.toString(),
        );

        if (part != null &&
            condition != null &&
            part.section == section) {
          conditions[part] = condition;
        }
      }
    }

    return InspectionResult(
      section: section,
      partsConditions: conditions,
      imagePath: map['imagePath']?.toString(),
      notes: map['notes']?.toString() ?? '',
    );
  }
}
