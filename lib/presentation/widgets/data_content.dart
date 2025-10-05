import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/backend_data_cubit.dart';
import '../cubit/backend_data_state.dart';
import 'state_widgets.dart';

class DataContent extends StatelessWidget {
  final BackendDataState state;

  const DataContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is BackendDataInitial) {
      return const InitialStateWidget();
    } else if (state is BackendDataLoading) {
      return const LoadingStateWidget();
    } else if (state is BackendDataLoaded) {
      return LoadedStateWidget(data: (state as BackendDataLoaded).data);
    } else if (state is BackendDataError) {
      return ErrorStateWidget(
        message: (state as BackendDataError).message,
        onRetry: () => context.read<BackendDataCubit>().refreshData(),
      );
    }
    return const SizedBox.shrink();
  }
}
