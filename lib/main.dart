import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_perfil_dev/data/developer_data.dart';
import 'package:mi_perfil_dev/providers/theme_provider.dart';
import 'package:mi_perfil_dev/screens/profile_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MiPerfilDevApp(),
    ),
  );
}

class MiPerfilDevApp extends ConsumerWidget {
  const MiPerfilDevApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    const seedColor = Color(0xFF3949AB);

    return MaterialApp(
      title: 'Mi Perfil Dev',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ProfileScreen(profile: initialDeveloperProfile),
    );
  }
}
