package com.expensetracker.expense_tracker.notificationbridge

import android.content.pm.ApplicationInfo
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log

class ExpenseNotificationListenerService : NotificationListenerService() {
    override fun onListenerConnected() {
        super.onListenerConnected()

        if (isDebuggable()) {
            Log.d(TAG, "Notification listener connected")
        }
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()

        if (isDebuggable()) {
            Log.w(TAG, "Notification listener disconnected")
        }
    }

    override fun onNotificationPosted(statusBarNotification: StatusBarNotification?) {
        if (statusBarNotification == null) {
            return
        }

        try {
            val payload = NormalizedNotificationPayload.fromStatusBarNotification(
                context = applicationContext,
                statusBarNotification = statusBarNotification,
            )

            NotificationEventRelay.publish(payload)

            if (isDebuggable()) {
                Log.d(TAG, "Notification captured from ${statusBarNotification.packageName}")
            }
        } catch (error: Exception) {
            if (isDebuggable()) {
                Log.w(
                    TAG,
                    "Failed to normalize notification from ${statusBarNotification.packageName}",
                    error,
                )
            }

            NotificationEventRelay.reportError(
                code = "notification_normalization_failed",
                message = "A notification could not be normalized.",
            )
        }
    }

    private fun isDebuggable(): Boolean {
        return applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0
    }

    private companion object {
        const val TAG = "ExpenseNotifListener"
    }
}
