import '../../domain/entities/backend_item_entity.dart';

/// Модель данных для работы с JSON
/// Наследуется от Entity и добавляет методы сериализации
class BackendItemModel extends BackendItemEntity {
  const BackendItemModel({required super.name, required super.description});

  /// Создание объекта из JSON с безопасным извлечением данных
  factory BackendItemModel.fromJson(Map<String, dynamic> json) {
    return BackendItemModel(
      name: json['name']?.toString() ?? 'Неизвестно',
      description: json['description']?.toString() ?? 'Описание отсутствует',
    );
  }

  /// Преобразование объекта в JSON для отправки на сервер
  Map<String, dynamic> toJson() {
    return {'name': name, 'description': description};
  }
}
