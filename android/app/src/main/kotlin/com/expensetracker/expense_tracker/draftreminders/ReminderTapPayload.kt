package com.expensetracker.expense_tracker.draftreminders

import android.content.Intent

object ReminderTapPayload {
    const val ACTION_OPEN_DRAFT_REMINDER =
        "com.expensetracker.expense_tracker.OPEN_DRAFT_REMINDER"
    const val EXTRA_TRANSACTION_ID = "transactionId"
    const val EXTRA_NOTIFICATION_ID = "notificationId"
    const val EXTRA_RECEIVED_AT = "receivedAt"

    fun fromIntent(intent: Intent?): Map<String, Any?>? {
        if (intent?.action != ACTION_OPEN_DRAFT_REMINDER) {
            return null
        }

        val transactionId = intent.getIntExtra(EXTRA_TRANSACTION_ID, 0)
        if (transactionId <= 0) {
            return null
        }

        val notificationId = intent.getIntExtra(EXTRA_NOTIFICATION_ID, transactionId)
        val receivedAt = intent.getLongExtra(EXTRA_RECEIVED_AT, System.currentTimeMillis())

        return mapOf(
            "transactionId" to transactionId,
            "notificationId" to notificationId,
            "receivedAt" to receivedAt,
        )
    }
}
