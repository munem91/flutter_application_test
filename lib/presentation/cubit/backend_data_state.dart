import 'package:equatable/equatable.dart';
import '../../../domain/entities/backend_item_entity.dart';

/// Базовый класс для всех состояний
abstract class BackendDataState extends Equatable {
  const BackendDataState();

  @override
  List<Object> get props => [];
}

/// Начальное состояние - данные еще не загружались
class BackendDataInitial extends BackendDataState {
  const BackendDataInitial();
}

/// Состояние загрузки - показываем индикатор прогресса
class BackendDataLoading extends BackendDataState {
  const BackendDataLoading();
}

/// Состояние успешной загрузки данных
class BackendDataLoaded extends BackendDataState {
  /// Загруженные данные
  final List<BackendItemEntity> data;

  /// Время последнего обновления
  final DateTime lastUpdated;

  BackendDataLoaded(this.data) : lastUpdated = DateTime.now();

  /// Проверка на пустой список
  bool get isEmpty => data.isEmpty;

  /// Количество элементов
  int get itemCount => data.length;

  @override
  List<Object> get props => [data, lastUpdated];
}

/// Состояние ошибки
class BackendDataError extends BackendDataState {
  /// Сообщение об ошибке
  final String message;

  /// Время возникновения ошибки
  final DateTime timestamp;

  BackendDataError(this.message) : timestamp = DateTime.now();

  @override
  List<Object> get props => [message, timestamp];
}
