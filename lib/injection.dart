import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pigeon_tomopet/features/pet/data/datasources/pet_local_data_source.dart';
import 'package:pigeon_tomopet/features/pet/data/repositories/pet_repository_impl.dart';
import 'package:pigeon_tomopet/features/pet/domain/repositories/pet_repository.dart';
import 'package:pigeon_tomopet/core/services/theme_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage());
  }
  if (!getIt.isRegistered<PetLocalDataSource>()) {
    getIt.registerLazySingleton<PetLocalDataSource>(() => PetLocalDataSource());
  }
  if (!getIt.isRegistered<PetRepository>()) {
    getIt.registerLazySingleton<PetRepository>(() => PetRepositoryImpl(getIt<PetLocalDataSource>()));
  }
  if (!getIt.isRegistered<ThemeService>()) {
    getIt.registerLazySingleton<ThemeService>(() => ThemeService(getIt<FlutterSecureStorage>()));
  }
}