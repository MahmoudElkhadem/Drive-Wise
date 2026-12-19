import 'package:cars/features/inspection/model/car_inspection_model.dart';
import 'package:hive_flutter/hive_flutter.dart';


class InspectionLocalDataSource {
  static const String boxName = 'car_inspections';

  Future<Box<Map>> get _box async {
    return await Hive.openBox<Map>(boxName);
  }

  // Save inspection
  Future<void> saveInspection(
      CarInspectionModel inspection,
      ) async {
    final box = await _box;

    await box.put(
      inspection.id,
      inspection.toMap(),
    );
  }

  // Get inspection by ID
  Future<CarInspectionModel?> getInspection(
      String id,
      ) async {
    final box = await _box;

    final data = box.get(id);

    if (data == null) return null;

    return CarInspectionModel.fromMap(
      Map<String, dynamic>.from(data),
    );
  }

  // Get all inspections
  Future<List<CarInspectionModel>> getAllInspections() async {
    final box = await _box;

    return box.values.map((data) {
      return CarInspectionModel.fromMap(
        Map<String, dynamic>.from(data),
      );
    }).toList();
  }

  // Delete inspection
  Future<void> deleteInspection(String id) async {
    final box = await _box;

    await box.delete(id);
  }
}
