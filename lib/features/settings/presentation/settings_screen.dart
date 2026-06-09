import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';
import 'package:pigeon_tomopet/core/constants/color_palette.dart';
import 'package:pigeon_tomopet/core/services/theme_service.dart';
import 'package:pigeon_tomopet/generated/l10n.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context)!.settings),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  title: Text(S.of(context)!.darkMode),
                  trailing: Switch(
                    value: state.isDarkMode,
                    onChanged: (value) => context.read<ThemeCubit>().setDarkMode(value),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  S.of(context)!.theme,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: ThemeType.values.map((type) {
                    return ChoiceChip(
                      label: Text(type.name.toUpperCase()),
                      selected: state.themeType == type,
                      onSelected: (_) => context.read<ThemeCubit>().setTheme(type),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  S.of(context)!.colorBlindMode,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: ColorBlindMode.values.map((mode) {
                    return ChoiceChip(
                      label: Text(mode.name),
                      selected: state.colorBlindMode == mode,
                      onSelected: (_) => context.read<ThemeCubit>().setColorBlindMode(mode),
                    );
                  }).toList(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}