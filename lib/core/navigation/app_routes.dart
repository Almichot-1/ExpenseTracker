abstract final class AppRoutes {
  static const String launch = '/';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';
  static const String history = '/history';
  static const String unclassifiedQueue = '/queue';
  static const String settings = '/settings';
  static const String transactionDetail = '/transactions/:transactionId';

  static String transactionDetailPath(int transactionId) {
    return '/transactions/$transactionId';
  }
}
