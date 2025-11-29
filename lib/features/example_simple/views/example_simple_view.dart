import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_shimmer.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/example_simple/logics/example_simple_cubit.dart';
import 'package:peta_mobile/main.dart';

class ExampleSimpleView extends StatelessWidget {
  const ExampleSimpleView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExampleSimpleCubit, ExampleSimpleState>(
      builder: (context, state) {
        if (state.status == GlobalState.loading) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: AppShimmer(
              MediaQuery.of(context).size.height * 0.8,
              double.infinity,
              12,
            ),
          );
        }

        if (state.status == GlobalState.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(state.errorMessage),
                const SizedBox(height: 16),
                AppButton(
                  label: 'Coba Lagi',
                  onTap: () {},
                  type: AppButtonType.error,
                  size: AppButtonSize.medium,
                  isFullWidth: true,
                ),
              ],
            ),
          );
        }

        final exampleSimpleData = state.exampleSimpleData;
        if (exampleSimpleData == null) {
          return const Center(
            child: Text('Data kebijakan privasi tidak ditemukan'),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              exampleSimpleData.content.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Text(
              exampleSimpleData.content.title,
              textAlign: TextAlign.start,
              style: appTextTheme(context).bodyMedium?.copyWith(
                 fontWeight: FontWeight.w400,
                 color: appColorScheme(context).onSurface,
               ),
            ),
            const SizedBox(height: 16),
            Text(
              exampleSimpleData.slug,
              textAlign: TextAlign.start,
              style: appTextTheme(context).labelMedium?.copyWith(
                 fontWeight: FontWeight.w400,
                 color: appColorScheme(context).surfaceDim,
               ),
            ),
            const SizedBox(height: 12),
            Text(
              exampleSimpleData.content.content,
              textAlign: TextAlign.start,
              style: appTextTheme(context).bodyMedium?.copyWith(
                 fontWeight: FontWeight.w400,
                 color: appColorScheme(context).onSurface,
               ),
            ),
          ],
        );
      },
    );
  }
}
