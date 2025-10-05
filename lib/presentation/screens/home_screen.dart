import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/backend_data_cubit.dart';
import '../cubit/backend_data_state.dart';
import '../widgets/section_header.dart';
import '../widgets/data_content.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeScreenContent();
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Данные с бэкенда'),
        actions: [
          IconButton(
            onPressed: () => _refreshData(context),
            icon: const Icon(Icons.refresh),
            tooltip: 'Обновить данные',
          ),
        ],
      ),
      body: Column(
        children: [
          const SectionHeader(),

          Expanded(
            child: BlocBuilder<BackendDataCubit, BackendDataState>(
              builder: (context, state) => DataContent(state: state),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _refreshData(context),
        tooltip: 'Обновить данные',
        child: const Icon(Icons.refresh),
      ),
    );
  }

  void _refreshData(BuildContext context) {
    context.read<BackendDataCubit>().refreshData();
  }
}
