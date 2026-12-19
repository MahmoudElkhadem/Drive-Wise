import 'package:cars/features/inspection/model/car_inspection_model.dart';

enum InspectionStatus {
  initial,
  loading,
  loaded,
  saving,
  saved,
  error,
}

class InspectionState {
  final InspectionStatus status;
  final CarInspectionModel? inspection;
  final String? errorMessage;
  final List<CarInspectionModel> inspections;

  const InspectionState({
    this.status = InspectionStatus.initial,
    this.inspection,
    this.errorMessage,
    this.inspections = const [],
  });

  InspectionState copyWith({
    InspectionStatus? status,
    CarInspectionModel? inspection,
    String? errorMessage,
    bool clearError = false,
    List<CarInspectionModel>? inspections,
  }) {
    return InspectionState(
      status: status ?? this.status,
      inspection: inspection ?? this.inspection,
      errorMessage: clearError
          ? null
          : errorMessage ?? this.errorMessage,
      inspections: inspections ?? this.inspections,
    );
  }
}
