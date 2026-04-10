import 'dart:async';

import 'package:expense_tracker/app/bootstrap/app_startup_state.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/core/database/seed/database_seeder.dart';
import 'package:expense_tracker/features/settings/data/app_preferences_repository.dart';
import 'package:flutter/foundation.dart';

class AppStartupCoordinator extends ChangeNotifier {
  AppStartupCoordinator({
    required DatabaseSeeder seeder,
    required AppPreferencesRepository appPreferencesRepository,
  }) : _seeder = seeder,
       _appPreferencesRepository = appPreferencesRepository {
    _bootstrap();
  }

  final DatabaseSeeder _seeder;
  final AppPreferencesRepository _appPreferencesRepository;

  StreamSubscription<AppPreference?>? _preferencesSubscription;
  AppStartupState _state = const AppStartupState.loading();

  AppStartupState get state => _state;

  Future<void> retry() async {
    await _preferencesSubscription?.cancel();
    _state = const AppStartupState.loading();
    notifyListeners();
    await _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      await _seeder.initialize();
      await _preferencesSubscription?.cancel();
      _preferencesSubscription = _appPreferencesRepository
          .watchPreferences()
          .listen(
            (preferences) {
              if (preferences == null) {
                _state = const AppStartupState.loading();
              } else if (preferences.hasCompletedOnboarding) {
                _state = const AppStartupState.ready();
              } else {
                _state = const AppStartupState.needsOnboarding();
              }
              notifyListeners();
            },
            onError: (Object error, StackTrace stackTrace) {
              _state = AppStartupState.failure(error);
              notifyListeners();
            },
          );
    } catch (error) {
      _state = AppStartupState.failure(error);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _preferencesSubscription?.cancel();
    super.dispose();
  }
}
