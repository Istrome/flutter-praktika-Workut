import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../di/di.dart';
import '../routes.dart';
import '../theme/theme_toggle_action.dart';
import 'pushups/bloc/pushups_bloc.dart';

// Экран выбора вида отжиманий (данные из БД через PushupsBloc)
class PushupsPage extends StatelessWidget {
  const PushupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PushupsBloc>()..add(const LoadPushupsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Виды отжиманий'),
          centerTitle: true,
          actions: const [ThemeToggleAction()],
        ),
        body: BlocBuilder<PushupsBloc, PushupsState>(
          builder: (context, state) {
            return switch (state) {
              PushupsLoading() =>
                const Center(child: CircularProgressIndicator()),
              PushupsError(:final message) => Center(child: Text(message)),
              PushupsLoaded(:final variants) => ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: variants.length,
                  itemBuilder: (context, index) {
                    final variant = variants[index];
                    return Card(
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(variant.image,
                              width: 56, height: 56, fit: BoxFit.cover),
                        ),
                        title: Text(variant.title),
                        subtitle: Text(variant.shortDescription),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pushNamed(
                            context, Routes.detail,
                            arguments: variant),
                      ),
                    );
                  },
                ),
            };
          },
        ),
      ),
    );
  }
}
