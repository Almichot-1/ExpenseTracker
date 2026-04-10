package com.expensetracker.expense_tracker.draftreminders

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import com.expensetracker.expense_tracker.MainActivity

class DraftReminderNotifier(private val context: Context) {
    fun postDraftReminder(arguments: Any?): Map<String, Any?> {
        val request = DraftReminderRequest.from(arguments) ?: return mapOf(
            "status" to "failed",
            "notificationId" to null,
        )

        if (!NotificationManagerCompat.from(context).areNotificationsEnabled()) {
            return mapOf(
                "status" to "notificationsDisabled",
                "notificationId" to request.notificationId,
            )
        }

        if (
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(
                context,
                Manifest.permission.POST_NOTIFICATIONS,
            ) != PackageManager.PERMISSION_GRANTED
        ) {
            return mapOf(
                "status" to "permissionDenied",
                "notificationId" to request.notificationId,
            )
        }

        ensureChannel()

        val openIntent = Intent(context, MainActivity::class.java).apply {
            action = ReminderTapPayload.ACTION_OPEN_DRAFT_REMINDER
            putExtra(ReminderTapPayload.EXTRA_TRANSACTION_ID, request.transactionId)
            putExtra(ReminderTapPayload.EXTRA_NOTIFICATION_ID, request.notificationId)
            putExtra(ReminderTapPayload.EXTRA_RECEIVED_AT, System.currentTimeMillis())
            flags = Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            context,
            request.notificationId,
            openIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_popup_reminder)
            .setContentTitle(request.title)
            .setContentText(request.body)
            .setStyle(NotificationCompat.BigTextStyle().bigText(request.body))
            .setContentIntent(pendingIntent)
            .setAutoCancel(true)
            .setCategory(NotificationCompat.CATEGORY_REMINDER)
            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
            .build()

        return try {
            NotificationManagerCompat.from(context).notify(request.notificationId, notification)
            mapOf(
                "status" to "posted",
                "notificationId" to request.notificationId,
            )
        } catch (_: SecurityException) {
            mapOf(
                "status" to "permissionDenied",
                "notificationId" to request.notificationId,
            )
        } catch (_: Exception) {
            mapOf(
                "status" to "failed",
                "notificationId" to request.notificationId,
            )
        }
    }

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            return
        }

        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val channel = NotificationChannel(
            CHANNEL_ID,
            CHANNEL_NAME,
            NotificationManager.IMPORTANCE_DEFAULT,
        ).apply {
            description = CHANNEL_DESCRIPTION
        }
        manager.createNotificationChannel(channel)
    }

    private companion object {
        const val CHANNEL_ID = "expense_tracker_draft_reminders"
        const val CHANNEL_NAME = "Expense draft reminders"
        const val CHANNEL_DESCRIPTION =
            "Reminds you to review saved draft expenses when you are ready."
    }
}

private data class DraftReminderRequest(
    val transactionId: Int,
    val notificationId: Int,
    val title: String,
    val body: String,
) {
    companion object {
        fun from(arguments: Any?): DraftReminderRequest? {
            val payload = arguments as? Map<*, *> ?: return null
            val transactionId = readInt(payload["transactionId"])
            if (transactionId <= 0) {
                return null
            }

            val notificationId = readInt(payload["notificationId"]).takeIf { it > 0 } ?: transactionId
            val title = readString(payload["title"]).ifBlank { return null }
            val body = readString(payload["body"]).ifBlank {
                "Tap to review and classify it when you are ready."
            }

            return DraftReminderRequest(
                transactionId = transactionId,
                notificationId = notificationId,
                title = title,
                body = body,
            )
        }

        private fun readInt(value: Any?): Int {
            return when (value) {
                is Int -> value
                is Number -> value.toInt()
                is String -> value.toIntOrNull() ?: 0
                else -> 0
            }
        }

        private fun readString(value: Any?): String {
            return when (value) {
                is String -> value.trim()
                is Number,
                is Boolean,
                -> value.toString()
                else -> ""
            }
        }
    }
}
