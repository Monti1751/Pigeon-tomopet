import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pigeon_tomopet/core/constants/app_constants.dart';
import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';
import 'package:pigeon_tomopet/features/pet/domain/repositories/pet_repository.dart';
import 'package:equatable/equatable.dart';

class PetState extends Equatable {
  final PetEntity? pet;
  final bool isLoading;

  const PetState({this.pet, this.isLoading = false});

  PetState copyWith({PetEntity? pet, bool? isLoading}) {
    return PetState(
      pet: pet ?? this.pet,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [pet, isLoading];
}

class PetInitial extends PetState {
  const PetInitial() : super(isLoading: true);
}

class PetLoaded extends PetState {
  const PetLoaded(PetEntity pet) : super(pet: pet, isLoading: false);
}

class PetError extends PetState {
  const PetError(String message) : super(isLoading: false);
}

class PetCubit extends Cubit<PetState> {
  final PetRepository _repository;

  PetCubit(this._repository) : super(const PetInitial());

  Future<void> loadPet() async {
    try {
      final pet = await _repository.getPet();
      if (pet == null) {
        await _repository.initializePet('Pigeon');
        final newPet = await _repository.getPet();
        emit(PetLoaded(newPet!));
      } else {
        final degradedPet = await _degradeStats(pet);
        emit(PetLoaded(degradedPet));
      }
    } catch (e) {
      emit(PetState(isLoading: false));
    }
  }

  Future<PetEntity> _degradeStats(PetEntity pet) async {
    final now = DateTime.now();
    final difference = now.difference(pet.lastInteraction).inSeconds;
    final degradationAmount = (difference / 60).floor().clamp(0, 10);

    if (degradationAmount > 0) {
      final degradedPet = pet.copyWith(
        hunger: (pet.hunger - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        happiness: (pet.happiness - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        energy: (pet.energy - degradationAmount).clamp(AppConstants.minStatValue, AppConstants.maxStatValue),
        lastInteraction: now,
      );
      await _repository.savePet(degradedPet);
      return degradedPet;
    }
    return pet;
  }

  Future<void> feed(int amount) async {
    final currentState = state;
    if (currentState.pet != null) {
      await _repository.feedPet(amount);
      final updatedPet = await _repository.getPet();
      if (updatedPet != null) emit(PetLoaded(updatedPet));
    }
  }

  Future<void> play(int amount) async {
    final currentState = state;
    if (currentState.pet != null) {
      await _repository.playWithPet(amount);
      final updatedPet = await _repository.getPet();
      if (updatedPet != null) emit(PetLoaded(updatedPet));
    }
  }

  Future<void> rest(int amount) async {
    final currentState = state;
    if (currentState.pet != null) {
      await _repository.restPet(amount);
      final updatedPet = await _repository.getPet();
      if (updatedPet != null) emit(PetLoaded(updatedPet));
    }
  }
}