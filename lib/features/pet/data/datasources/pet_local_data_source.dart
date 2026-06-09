import 'package:pigeon_tomopet/core/constants/app_constants.dart';
import 'package:pigeon_tomopet/features/pet/data/models/pet_model.dart';
import 'package:pigeon_tomopet/features/pet/domain/entities/pet_entity.dart';

class PetLocalDataSource {
  static final PetLocalDataSource _instance = PetLocalDataSource._internal();
  factory PetLocalDataSource() => _instance;
  PetLocalDataSource._internal();

  PetModel? _pet;

  Future<PetModel?> getPet() async {
    return _pet;
  }

  Future<void> savePet(PetModel pet) async {
    _pet = pet;
  }
}