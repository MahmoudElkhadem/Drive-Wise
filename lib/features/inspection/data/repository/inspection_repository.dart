import 'package:cars/features/inspection/model/car_inspection_model.dart';


abstract class InspectionRepository {
  Future<void> saveInspection(
      CarInspectionModel inspection,
      );

  Future<CarInspectionModel?> getInspection(
      String id,
      );

  Future<List<CarInspectionModel>> getAllInspections();

  Future<void> deleteInspection(
      String id,
      );
}
