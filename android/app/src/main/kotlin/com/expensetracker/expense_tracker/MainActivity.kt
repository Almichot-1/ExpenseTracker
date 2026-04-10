package com.expensetracker.expense_tracker

import android.content.Intent
import com.expensetracker.expense_tracker.draftreminders.ReminderNotificationPlugin
import com.expensetracker.expense_tracker.notificationbridge.NotificationBridgePlugin
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var notificationBridgePlugin: NotificationBridgePlugin? = null
    private var reminderNotificationPlugin: ReminderNotificationPlugin? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        notificationBridgePlugin = NotificationBridgePlugin(
            context = applicationContext,
            messenger = flutterEngine.dartExecutor.binaryMessenger,
            activityProvider = { this },
        )
        reminderNotificationPlugin = ReminderNotificationPlugin(
            context = applicationContext,
            messenger = flutterEngine.dartExecutor.binaryMessenger,
            activityProvider = { this },
        )
        reminderNotificationPlugin?.handleIntent(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        reminderNotificationPlugin?.handleIntent(intent)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        notificationBridgePlugin?.dispose()
        notificationBridgePlugin = null
        reminderNotificationPlugin?.dispose()
        reminderNotificationPlugin = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
