# Clean Architecture Flutter Demo

Демонстрация Clean Architecture в Flutter с управлением состоянием через BLoC/Cubit.

## Архитектура

```
lib/
├── core/                    # Основная конфигурация
│   └── dependency_injection.dart
├── domain/                  # Бизнес логика
│   ├── entities/           # Сущности
│   ├── repositories/       # Абстрактные репозитории  
│   └── usecases/          # Случаи использования
├── data/                   # Данные и внешние источники
│   ├── models/            # Модели данных
│   └── repositories/      # Реализации репозиториев
└── presentation/          # UI слой
    ├── cubit/            # Управление состоянием
    ├── screens/          # Экраны
    └── widgets/          # UI компоненты
```

## Технологии

- **Flutter**: ^3.8.1
- **flutter_bloc**: ^8.1.3 - управление состоянием
- **equatable**: ^2.0.5 - сравнение объектов  
- **get_it**: ^7.6.4 - dependency injection

## Особенности

- ✅ Clean Architecture
- ✅ Управление состоянием с Cubit
- ✅ Dependency Injection  
- ✅ Типобезопасность с Equatable
- ✅ Pull-to-refresh
- ✅ Обработка состояний (загрузка, успех, ошибка)
- ✅ Поддержка Windows Desktop

## Запуск

```powershell
# Установка зависимостей
fvm flutter pub get

# Запуск на Windows
fvm flutter run -d windows

# Сборка release
fvm flutter build windows --release
```

## Архитектурные принципы

1. **Разделение ответственности** - каждый слой имеет четкое назначение
2. **Инверсия зависимостей** - высокоуровневые модули не зависят от низкоуровневых
3. **Единственная ответственность** - каждый класс отвечает за одну функцию
4. **Тестируемость** - легко тестировать благодаря DI и абстракциям