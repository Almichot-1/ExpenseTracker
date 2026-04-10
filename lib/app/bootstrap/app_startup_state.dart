enum AppStartupStatus { loading, needsOnboarding, ready, failure }

class AppStartupState {
  const AppStartupState._(this.status, {this.error});

  const AppStartupState.loading() : this._(AppStartupStatus.loading);

  const AppStartupState.needsOnboarding()
    : this._(AppStartupStatus.needsOnboarding);

  const AppStartupState.ready() : this._(AppStartupStatus.ready);

  const AppStartupState.failure(Object this.error)
    : status = AppStartupStatus.failure;

  final AppStartupStatus status;
  final Object? error;

  bool get isLoading => status == AppStartupStatus.loading;
  bool get isFailure => status == AppStartupStatus.failure;
  bool get requiresOnboarding => status == AppStartupStatus.needsOnboarding;
  bool get isReady => status == AppStartupStatus.ready;
}
