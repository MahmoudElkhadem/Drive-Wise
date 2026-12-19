
import 'package:cars/features/inspection/model/car_inspection_model.dart';

import '../data_sources/inspection_local_data_source.dart';
import 'inspection_repository.dart';

class InspectionRepositoryImpl
    implements InspectionRepository {

  final InspectionLocalDataSource localDataSource;

  InspectionRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<void> saveInspection(
      CarInspectionModel inspection,
      ) async {
    await localDataSource.saveInspection(inspection);
  }

  @override
  Future<CarInspectionModel?> getInspection(
      String id,
      ) async {
    return await localDataSource.getInspection(id);
  }

  @override
  Future<List<CarInspectionModel>> getAllInspections() async {
    return await localDataSource.getAllInspections();
  }

  @override
  Future<void> deleteInspection(String id) async {
    await localDataSource.deleteInspection(id);
  }
}
