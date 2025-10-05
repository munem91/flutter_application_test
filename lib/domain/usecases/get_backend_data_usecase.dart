import '../entities/backend_item_entity.dart';
import '../repositories/backend_data_repository.dart';

/// Use Case для получения данных с бэкенда
/// Инкапсулирует бизнес-логику и изолирует UI от деталей реализации
class GetBackendDataUsecase {
  final BackendDataRepository _repository;

  const GetBackendDataUsecase(this._repository);

  /// Выполнение use case - получение данных
  Future<List<BackendItemEntity>> execute() async {
    return await _repository.getBackendData();
  }
}
