import 'package:flutter/material.dart';

import '../core/services/preferences_controller.dart';
import 'main_shell.dart';
import 'routes.dart';
import 'theme.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';

class MealMateApp extends StatefulWidget {
  const MealMateApp({super.key});

  @override
  State<MealMateApp> createState() => _MealMateAppState();
}

class _MealMateAppState extends State<MealMateApp> {
  final PreferencesController _preferencesController = PreferencesController();

  @override
  void dispose() {
    _preferencesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _preferencesController,
      builder: (context, _) {
        return PreferencesScope(
          controller: _preferencesController,
          child: MaterialApp(
            title: 'MealMate',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            home: const MainShell(),
            routes: {
              AppRoutes.onboarding: (_) => const OnboardingPage(),
            },
            onGenerateRoute: (settings) {
              if (settings.name == AppRoutes.onboarding) {
                return MaterialPageRoute(
                  builder: (_) => const OnboardingPage(),
                );
              }
              return null;
            },
          ),
        );
      },
    );
  }
}

class PreferencesScope extends InheritedWidget {
  const PreferencesScope({
    super.key,
    required this.controller,
    required super.child,
  });

  final PreferencesController controller;

  static PreferencesController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<PreferencesScope>();
    assert(scope != null, 'PreferencesScope not found in widget tree');
    return scope!.controller;
  }

  @override
  bool updateShouldNotify(PreferencesScope oldWidget) {
    return controller != oldWidget.controller;
  }
}
