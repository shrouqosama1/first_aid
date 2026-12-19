
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'features/bookmarks/bookmarks_cubit.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'data/guide_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Open application storage boxes
  await Hive.openBox('guide');
  await Hive.openBox('bookmarks');
  await Hive.openBox('first_aid_kit');

  // Settings storage
  await Hive.openBox('settings');

  // Initialize guide repository
  final repository = GuideRepository();

  await repository.seed();
  // unawaited(repository.sync());

  runApp(
    RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => BookmarksCubit(),
        child: const FirstAidApp(),
      ),
    ),
  );
}

class FirstAidApp extends StatelessWidget {
  const FirstAidApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsBox = Hive.box('settings');

    return ValueListenableBuilder(
      valueListenable: settingsBox.listenable(),
      builder: (context, box, child) {
        final savedTheme =
            box.get('themeMode', defaultValue: 'system') as String;

        final selectedTheme = switch (savedTheme) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        };

        return MaterialApp(
          title: 'First Aid',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode: selectedTheme,
          onGenerateRoute: onGenerateRoute,
        );
      },
    );
  }
}
