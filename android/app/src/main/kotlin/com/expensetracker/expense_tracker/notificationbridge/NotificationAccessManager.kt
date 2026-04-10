package com.expensetracker.expense_tracker.notificationbridge

import android.content.Context
import androidx.core.app.NotificationManagerCompat

class NotificationAccessManager(private val context: Context) {
    fun isNotificationAccessGranted(): Boolean =
        NotificationManagerCompat.getEnabledListenerPackages(context)
            .contains(context.packageName)
}
