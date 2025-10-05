import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_backend_data_usecase.dart';
import 'backend_data_state.dart';

/// Cubit для управления состоянием загрузки данных
/// Обрабатывает все состояния: загрузка, успех, ошибка
class BackendDataCubit extends Cubit<BackendDataState> {
  final GetBackendDataUsecase _getBackendDataUsecase;

  BackendDataCubit(this._getBackendDataUsecase)
    : super(const BackendDataInitial());

  /// Получение данных с бэкенда
  Future<void> fetchData() async {
    try {
      emit(const BackendDataLoading());

      final data = await _getBackendDataUsecase.execute();

      emit(BackendDataLoaded(data));
    } catch (error) {
      final errorMessage = error.toString().replaceFirst('Exception: ', '');
      emit(BackendDataError(errorMessage));
    }
  }

  /// Принудительное обновление данных
  Future<void> refreshData() async {
    await fetchData();
  }
}
