import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pigeon_tomopet/injection.dart';
import 'package:pigeon_tomopet/core/constants/color_palette.dart';
import 'package:pigeon_tomopet/core/services/theme_service.dart';
import 'package:pigeon_tomopet/features/pet/presentation/pet_cubit.dart';
import 'package:pigeon_tomopet/features/pet/presentation/pet_screen.dart';
import 'package:pigeon_tomopet/features/pet/domain/repositories/pet_repository.dart';
import 'package:pigeon_tomopet/generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const PigeonTomagotchiApp());
}

class PigeonTomagotchiApp extends StatelessWidget {
  const PigeonTomagotchiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(getIt<ThemeService>()),
        ),
        BlocProvider(
          create: (_) => PetCubit(getIt<PetRepository>())..loadPet(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          final palette = CozyTheme.getPalette(themeState.themeType);
          return MaterialApp(
            title: 'Pigeon Tomagotchi',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.light(
                primary: palette.primary,
                secondary: palette.secondary,
                surface: palette.surface,
                onSurface: const Color(0xFF4E342E),
              ),
              scaffoldBackgroundColor: palette.background,
              textTheme: const TextTheme(
                bodyLarge: TextStyle(color: Color(0xFF4E342E)),
                bodyMedium: TextStyle(color: Color(0xFF4E342E)),
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFFA8E6CF),
                foregroundColor: Color(0xFF4E342E),
              ),
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.dark(
                primary: palette.primary,
                secondary: palette.secondary,
                surface: palette.surface,
                onSurface: Colors.white,
              ),
              scaffoldBackgroundColor: const Color(0xFF1E1E1E),
              textTheme: const TextTheme(
                bodyLarge: TextStyle(color: Colors.white),
                bodyMedium: TextStyle(color: Colors.white70),
              ),
            ),
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const PetScreen(),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.supportedLocales,
          );
        },
      ),
    );
  }
}