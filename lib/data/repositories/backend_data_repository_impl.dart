import 'package:flutter/material.dart';
import '../../domain/entities/backend_item_entity.dart';
import '../../domain/repositories/backend_data_repository.dart';
import '../models/backend_item_model.dart';

/// Реализация репозитория с моковыми данными
/// В реальном приложении здесь был бы HTTP клиент
class BackendDataRepositoryImpl implements BackendDataRepository {
  /// Имитация задержки сети
  static const Duration _networkDelay = Duration(seconds: 2);

  @override
  Future<List<BackendItemEntity>> getBackendData() async {
    try {
      // Имитация сетевого запроса
      await Future.delayed(_networkDelay);

      // Моковые данные для демонстрации
      final mockData = [
        {'name': 'Пользователь 1', 'description': 'Администратор системы'},
        {'name': 'Пользователь 2', 'description': 'Модератор контента'},
        {'name': 'Пользователь 3', 'description': 'Обычный пользователь'},
        {'name': 'Пользователь 4', 'description': 'Гостевой аккаунт'},
        {'name': 'Пользователь 5', 'description': 'Тестовый пользователь'},
      ];

      // Преобразование JSON в модели
      return mockData.map((item) => BackendItemModel.fromJson(item)).toList();
    } catch (error) {
      debugPrint('Ошибка при получении данных: $error');
      throw Exception('Не удалось загрузить данные с сервера');
    }
  }
}
