// ignore_for_file: avoid_print

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trademore_app/Screens/auth.dart';
//import 'package:trademore_app/Screens/home.dart';
import 'package:trademore_app/firebase_options.dart';
import 'package:trademore_app/providers/scripture_getter.dart';
import 'package:trademore_app/providers/theme_provider.dart';
import 'package:workmanager/workmanager.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color(0xFFED3237),
);

var kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: const Color(0xFFED3237),
);

const fetchVerseTask = "fetchDailyPassage";

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    switch (task) {
      case fetchVerseTask:
        final passageData = await fetchDailyBibleVerse();
        // ignore: duplicate_ignore
        // ignore: avoid_print
        print('Fetched verse: ${passageData['text']}');
        print('Fetched reference: ${passageData['reference']}');
        break;
      default:
        throw Exception('Unknown task: $task');
    }

    return Future.value(true);
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  Workmanager().registerPeriodicTask(
    "1",
    fetchVerseTask,
    frequency: const Duration(hours: 24),
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(
    child: MyApp(),
  ));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    return SafeArea(
      child: MaterialApp(
        darkTheme: ThemeData.dark().copyWith(
          brightness: Brightness.dark,
          drawerTheme:
              DrawerThemeData(backgroundColor: Colors.black.withOpacity(0.8)),
          colorScheme: kDarkColorScheme,
          cardTheme: const CardThemeData().copyWith(
            color: kDarkColorScheme.secondaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          ),
          textTheme: TextTheme(
              headlineMedium:
                  TextStyle(color: Theme.of(context).scaffoldBackgroundColor)),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
                backgroundColor: kDarkColorScheme.primaryContainer,
                foregroundColor: kDarkColorScheme.onPrimaryContainer),
          ),
        ),
        theme: ThemeData().copyWith(
            brightness: Brightness.light,
            drawerTheme:
                DrawerThemeData(backgroundColor: Colors.white.withOpacity(0.8)),
            colorScheme: kColorScheme,
            appBarTheme: const AppBarTheme().copyWith(),
            textTheme: const TextTheme(
                headlineMedium: TextStyle(color: Color(0xff4A4A4A)))),
        themeMode: themeMode,
        debugShowCheckedModeBanner: false,
        home: const AuthScreen(),
      ),
    );
  }
}
