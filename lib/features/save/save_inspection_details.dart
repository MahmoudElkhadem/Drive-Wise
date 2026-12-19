
import 'dart:io';

import 'package:cars/features/inspection/model/car_inspection_model.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/model/inspection_result.dart';
import 'package:flutter/material.dart';

class SaveInspectionDetails extends StatelessWidget {
  final CarInspectionModel inspection;
  final VoidCallback? onDelete;

  const SaveInspectionDetails({
    super.key,
    required this.inspection,
    this.onDelete,
  });

  static const Color accentColor = Color(0xFFC7F34B);
  static const Color backgroundColor = Color(0xFF1A211B);
  static const Color cardColor = Color(0xFF252D26);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Inspection Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (onDelete != null)
            IconButton(
              onPressed: () => _confirmDelete(context),
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.redAccent,
                size: 25,
              ),
              tooltip: 'Delete inspection',
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard(),

          const SizedBox(height: 24),

          const Text(
            'Inspection Sections',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          ...InspectionSection.values.map((section) {
            final result = inspection.getSection(section);

            return InspectionSectionCard(
              result: result,
            );
          }),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: const Text(
            'Delete Inspection?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to delete this inspection?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      onDelete?.call();
    }
  }

  Widget _buildSummaryCard() {
    final score = inspection.overallScore;
    final progress = inspection.progress;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overall Car Condition',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      score == null ? '--' : '$score%',
                      style: const TextStyle(
                        color: accentColor,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      score == null
                          ? 'Not evaluated'
                          : _getConditionLabel(score),
                      style: const TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: 75,
                height: 75,
                child: CircularProgressIndicator(
                  value: score == null ? 0 : score / 100,
                  strokeWidth: 7,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation(
                    accentColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          const Text(
            'Inspection Progress',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.white12,
            valueColor: const AlwaysStoppedAnimation(
              accentColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '${inspection.completedPartsCount} / '
                '${InspectionPart.values.length} parts evaluated',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 16),

          const Divider(color: Colors.white12),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                color: accentColor,
                size: 17,
              ),

              const SizedBox(width: 8),

              Text(
                _formatDate(inspection.createdAt),
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getConditionLabel(int score) {
    if (score >= 80) return 'Good Condition';
    if (score >= 40) return 'Fair Condition';
    return 'Poor Condition';
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}

// --------------------------------------------------
// Inspection Section Card
// --------------------------------------------------

class InspectionSectionCard extends StatelessWidget {
  final InspectionResult result;

  const InspectionSectionCard({
    super.key,
    required this.result,
  });

  static const Color accentColor = Color(0xFFC7F34B);
  static const Color cardColor = Color(0xFF252D26);

  @override
  Widget build(BuildContext context) {
    final score = result.score;

    final hasImage = result.imagePath != null &&
        result.imagePath!.trim().isNotEmpty;

    final hasNotes = result.notes.trim().isNotEmpty;

    final hasParts = result.partsConditions.isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            iconColor: accentColor,
            collapsedIconColor: Colors.white70,

            leading: Icon(
              _getSectionIcon(result.section),
              color: accentColor,
            ),

            title: Text(
              _formatName(result.section.name),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              '${result.completedPartsCount} parts evaluated',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),

            trailing: score == null
                ? const Text(
              'N/A',
              style: TextStyle(color: Colors.white54),
            )
                : Text(
              '$score%',
              style: TextStyle(
                color: _getScoreColor(score),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            childrenPadding: const EdgeInsets.fromLTRB(
              16, 0, 16, 16,
            ),

            children: [
              const Divider(color: Colors.white12),

              ...result.partsConditions.entries.map(
                    (entry) => _buildPartRow(
                  entry.key.name,
                  entry.value.score,
                ),
              ),

              if (hasImage) ...[
                const SizedBox(height: 16),
                _buildImage(),
              ],

              if (hasNotes) ...[
                const SizedBox(height: 16),
                _buildNotes(),
              ],

              if (!hasParts && !hasImage && !hasNotes)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'No inspection data available.',
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPartRow(String name, int score) {
    final color = _getScoreColor(score);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _formatName(name),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _getConditionLabel(score),
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // Inspection Image
  // --------------------------------------------------

  Widget _buildImage() {
    final imagePath = result.imagePath;

    if (imagePath == null || imagePath.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final imageFile = File(imagePath);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Inspection Photo',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            imageFile,
            width: double.infinity,
            height: 190,
            fit: BoxFit.cover,

            errorBuilder: (context, error, stackTrace) {
              debugPrint('Image Path: $imagePath');
              debugPrint('Image Exists: ${imageFile.existsSync()}');
              debugPrint('Image Error: $error');

              return Container(
                height: 120,
                width: double.infinity,
                color: Colors.white10,
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white54,
                      size: 30,
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Image not found',
                      style: TextStyle(
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // Inspection Notes
  // --------------------------------------------------

  Widget _buildNotes() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.notes,
                color: accentColor,
                size: 18,
              ),

              SizedBox(width: 8),

              Text(
                'Notes',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            result.notes,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // Helpers
  // --------------------------------------------------

  String _getConditionLabel(int score) {
    if (score >= 80) return 'Good';
    if (score >= 40) return 'Fair';
    return 'Poor';
  }

  Color _getScoreColor(int score) {
    if (score >= 80) return Colors.greenAccent;
    if (score >= 40) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  String _formatName(String name) {
    if (name.isEmpty) return name;

    final formatted = name.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
          (match) => '${match[1]} ${match[2]}',
    );

    return formatted[0].toUpperCase() + formatted.substring(1);
  }

  IconData _getSectionIcon(InspectionSection section) {
    switch (section) {
      case InspectionSection.exterior:
        return Icons.directions_car_outlined;

      case InspectionSection.interior:
        return Icons.airline_seat_recline_normal;

      case InspectionSection.engineMechanical:
        return Icons.settings;

      case InspectionSection.chassis:
        return Icons.construction;

      case InspectionSection.documents:
        return Icons.document_scanner_outlined;
    }
  }
}
