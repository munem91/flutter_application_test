import 'package:get_it/get_it.dart';
import '../data/repositories/backend_data_repository_impl.dart';
import '../domain/repositories/backend_data_repository.dart';
import '../domain/usecases/get_backend_data_usecase.dart';
import '../presentation/cubit/backend_data_cubit.dart';

/// Глобальный экземпляр DI контейнера
final getIt = GetIt.instance;

/// Конфигурация зависимостей приложения
void configureDependencies() {
  // Регистрация репозитория как Singleton
  getIt.registerLazySingleton<BackendDataRepository>(
    () => BackendDataRepositoryImpl(),
  );

  // Регистрация Use Case как Singleton
  getIt.registerLazySingleton<GetBackendDataUsecase>(
    () => GetBackendDataUsecase(getIt<BackendDataRepository>()),
  );

  // Регистрация Cubit как Factory (новый экземпляр каждый раз)
  getIt.registerFactory<BackendDataCubit>(
    () => BackendDataCubit(getIt<GetBackendDataUsecase>()),
  );
}
