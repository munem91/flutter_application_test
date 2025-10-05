import '../entities/backend_item_entity.dart';

/// Абстрактный репозиторий для работы с данными
/// Определяет контракт для получения данных из различных источников
abstract class BackendDataRepository {
  /// Получение списка элементов данных
  Future<List<BackendItemEntity>> getBackendData();
}
