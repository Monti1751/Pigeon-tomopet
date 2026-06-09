import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';
import 'package:pigeon_tomopet/core/services/notification_service.dart';
import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';
import 'package:pigeon_tomopet/features/pet/presentation/pet_cubit.dart';
import 'package:pigeon_tomopet/features/settings/presentation/settings_screen.dart';
import 'package:pigeon_tomopet/generated/l10n.dart';

class PetScreen extends StatelessWidget {
  const PetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final texts = s ?? S(Locale('en'));
    
    return Scaffold(
      appBar: AppBar(
        title: Text(texts.appTitle),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: BlocConsumer<PetCubit, PetState>(
        listener: (context, state) {
          if (state.pet != null && state.pet!.needsAttention) {
            final notificationService = NotificationService();
            notificationService.checkAndNotify(state.pet!);
          }
        },
        builder: (context, state) {
          if (state.pet == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final pet = state.pet!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PetAvatar(pet: pet),
                const SizedBox(height: AppSpacing.xl),
                _StatBar(
                  label: texts.hunger,
                  value: pet.hunger.toDouble(),
                  color: Colors.orange,
                ),
                const SizedBox(height: AppSpacing.md),
                _StatBar(
                  label: texts.happiness,
                  value: pet.happiness.toDouble(),
                  color: Colors.blue,
                ),
                const SizedBox(height: AppSpacing.md),
                _StatBar(
                  label: texts.energy,
                  value: pet.energy.toDouble(),
                  color: Colors.green,
                ),
                const SizedBox(height: AppSpacing.xxl),
                _ActionButtons(pet: pet),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PetAvatar extends StatelessWidget {
  final PetEntity pet;

  const _PetAvatar({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade200,
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
          width: 4,
        ),
      ),
      child: const Icon(
        Icons.pets,
        size: 100,
        color: Colors.brown,
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _StatBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          height: 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.grey.shade300,
          ),
          child: AnimatedBuilder(
            animation: AlwaysStoppedAnimation(value / AppConstants.maxStatValue),
            builder: (context, child) {
              return FractionallySizedBox(
                widthFactor: value / AppConstants.maxStatValue,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: color,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final PetEntity pet;

  const _ActionButtons({required this.pet});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context) ?? S(Locale('en'));
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ActionButton(
          label: s.feed,
          icon: Icons.restaurant,
          onPressed: () => context.read<PetCubit>().feed(15),
          color: Colors.orange,
        ),
        _ActionButton(
          label: s.play,
          icon: Icons.sports_esports,
          onPressed: () => context.read<PetCubit>().play(15),
          color: Colors.blue,
        ),
        _ActionButton(
          label: s.rest,
          icon: Icons.bedtime,
          onPressed: () => context.read<PetCubit>().rest(15),
          color: Colors.green,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FloatingActionButton(
          onPressed: onPressed,
          backgroundColor: color,
          child: Icon(icon),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label),
      ],
    );
  }
}