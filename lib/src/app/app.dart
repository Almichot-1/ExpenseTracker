import 'package:flutter/material.dart';

import '../features/notification_bridge/presentation/notification_bridge_debug_screen.dart';
import 'app_theme.dart';

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const NotificationBridgeDebugApp(),
    );
  }
}
