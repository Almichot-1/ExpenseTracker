package com.expensetracker.expense_tracker.notificationbridge

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class NotificationBridgePlugin(
    context: Context,
    messenger: BinaryMessenger,
    private val activityProvider: () -> Activity?,
) : MethodChannel.MethodCallHandler {
    private val applicationContext = context.applicationContext
    private val accessManager = NotificationAccessManager(applicationContext)
    private val installedAppsReader = InstalledAppsReader(applicationContext)
    private val methodChannel = MethodChannel(
        messenger,
        NotificationBridgeChannels.METHOD_CHANNEL,
    )
    private val eventChannel = EventChannel(
        messenger,
        NotificationBridgeChannels.EVENT_CHANNEL,
    )
    private val eventStreamHandler = NotificationEventStreamHandler()

    init {
        methodChannel.setMethodCallHandler(this)
        eventChannel.setStreamHandler(eventStreamHandler)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "openNotificationListenerSettings" -> {
                openNotificationListenerSettings()
                result.success(null)
            }

            "isNotificationAccessGranted" -> {
                result.success(accessManager.isNotificationAccessGranted())
            }

            "getInstalledApps" -> {
                result.success(installedAppsReader.getInstalledApps())
            }

            else -> result.notImplemented()
        }
    }

    fun dispose() {
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)
    }

    private fun openNotificationListenerSettings() {
        val activity = activityProvider()
        val intent = Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS).apply {
            if (activity == null) {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
        }

        activity?.startActivity(intent) ?: applicationContext.startActivity(intent)
    }
}
