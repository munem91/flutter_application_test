import 'package:equatable/equatable.dart';

/// Базовая сущность элемента данных
/// Содержит основные поля без привязки к реализации
class BackendItemEntity extends Equatable {
  /// Название элемента
  final String name;

  /// Описание элемента
  final String description;

  const BackendItemEntity({required this.name, required this.description});

  @override
  List<Object> get props => [name, description];

  @override
  String toString() =>
      'BackendItemEntity(name: $name, description: $description)';
}
