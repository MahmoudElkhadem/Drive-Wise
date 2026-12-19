import 'package:cars/features/inspection/data/repository/inspection_repository.dart';
import 'package:cars/features/inspection/model/car_inspection_model.dart';
import 'package:cars/features/inspection/model/inspection_enums.dart';
import 'package:cars/features/inspection/model/inspection_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'inspection_state.dart';

class InspectionCubit extends Cubit<InspectionState> {
  final InspectionRepository repository;

  InspectionCubit({
    required this.repository,
  }) : super(const InspectionState());

  // Start a new inspection.
  void startNewInspection() {
    final inspection = CarInspectionModel.empty(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
    );

    emit(
      InspectionState(
        status: InspectionStatus.loaded,
        inspection: inspection,
      ),
    );
  }

  // Update the condition of a specific car part.
  void updateCondition({
    required InspectionPart part,
    required InspectionCondition condition,
  }) {
    final inspection = state.inspection;

    if (inspection == null) return;

    final sectionResult = inspection.getSection(part.section);

    final updatedConditions =
    Map<InspectionPart, InspectionCondition>.from(
      sectionResult.partsConditions,
    );

    updatedConditions[part] = condition;

    final updatedSection = sectionResult.copyWith(
      partsConditions: updatedConditions,
    );

    _updateSection(
      inspection,
      part.section,
      updatedSection,
    );
  }

  // Update section image.
  void updateSectionImage({
    required InspectionSection section,
    required String imagePath,
  }) {
    final inspection = state.inspection;

    if (inspection == null) return;

    final sectionResult = inspection.getSection(section);

    final updatedSection = sectionResult.copyWith(
      imagePath: imagePath,
    );

    _updateSection(
      inspection,
      section,
      updatedSection,
    );
  }

  // Update section notes.
  void updateSectionNotes({
    required InspectionSection section,
    required String notes,
  }) {
    final inspection = state.inspection;

    if (inspection == null) return;

    final sectionResult = inspection.getSection(section);

    final updatedSection = sectionResult.copyWith(
      notes: notes,
    );

    _updateSection(
      inspection,
      section,
      updatedSection,
    );
  }

  // Update the inspection model.
  void _updateSection(
      CarInspectionModel inspection,
      InspectionSection section,
      InspectionResult updatedSection,
      ) {
    final updatedSections =
    Map<InspectionSection, InspectionResult>.from(
      inspection.sections,
    );

    updatedSections[section] = updatedSection;

    final updatedInspection = inspection.copyWith(
      sections: updatedSections,
    );

    emit(
      state.copyWith(
        status: InspectionStatus.loaded,
        inspection: updatedInspection,
        clearError: true,
      ),
    );
  }

  // Save inspection.
  Future<void> saveInspection({
    bool requireComplete = true,
  }) async {
    final inspection = state.inspection;

    if (inspection == null) return;

    if (requireComplete && !inspection.isComplete) {
      emit(
        state.copyWith(
          status: InspectionStatus.error,
          errorMessage:
          'Please complete all ${InspectionPart.values.length} inspection items. '
              '${inspection.completedPartsCount} completed.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: InspectionStatus.saving,
        clearError: true,
      ),
    );

    try {
      await repository.saveInspection(inspection);

      emit(
        state.copyWith(
          status: InspectionStatus.saved,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InspectionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // Load an existing inspection.
  Future<void> loadInspection(String id) async {
    emit(
      state.copyWith(
        status: InspectionStatus.loading,
        clearError: true,
      ),
    );

    try {
      final inspection = await repository.getInspection(id);

      if (inspection == null) {
        emit(
          state.copyWith(
            status: InspectionStatus.error,
            errorMessage: 'Inspection not found.',
          ),
        );
        return;
      }

      emit(
        InspectionState(
          status: InspectionStatus.loaded,
          inspection: inspection,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InspectionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadAllInspections() async {
    emit(state.copyWith(
      status: InspectionStatus.loading,
      clearError: true,
    ));

    try {
      final inspections = await repository.getAllInspections();

      emit(state.copyWith(
        status: InspectionStatus.loaded,
        inspections: inspections,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: InspectionStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  // Delete inspection.
  Future<void> deleteInspection(String id) async {
    try {
      await repository.deleteInspection(id);

      final updatedInspections = state.inspections
          .where((inspection) => inspection.id != id)
          .toList();

      emit(
        state.copyWith(
          status: InspectionStatus.loaded,
          inspections: updatedInspections,
          clearError: true,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: InspectionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
