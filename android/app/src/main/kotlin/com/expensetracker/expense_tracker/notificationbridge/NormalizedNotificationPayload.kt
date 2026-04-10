package com.expensetracker.expense_tracker.notificationbridge

import android.app.Notification
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.service.notification.StatusBarNotification

object NormalizedNotificationPayload {
    private val topLevelExtraKeys = setOf(
        Notification.EXTRA_TITLE,
        Notification.EXTRA_TEXT,
        Notification.EXTRA_SUB_TEXT,
    )

    fun fromStatusBarNotification(
        context: Context,
        statusBarNotification: StatusBarNotification,
    ): Map<String, Any?> {
        val notification = statusBarNotification.notification
        val extras = notification.extras

        return mapOf(
            "payloadVersion" to NotificationPayloadContract.NORMALIZED_NOTIFICATION_PAYLOAD_VERSION,
            "notificationKey" to statusBarNotification.key,
            "packageName" to statusBarNotification.packageName,
            "appLabel" to resolveAppLabel(context, statusBarNotification.packageName),
            "title" to readCharSequence(extras, Notification.EXTRA_TITLE),
            "text" to readCharSequence(extras, Notification.EXTRA_TEXT),
            "subText" to readCharSequence(extras, Notification.EXTRA_SUB_TEXT),
            "postTime" to statusBarNotification.postTime,
            "isOngoing" to statusBarNotification.isOngoing,
            "channelId" to if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                notification.channelId
            } else {
                null
            },
            "tag" to statusBarNotification.tag,
            "extras" to normalizeExtras(extras),
        )
    }

    private fun resolveAppLabel(context: Context, packageName: String): String {
        val packageManager = context.packageManager

        return try {
            val applicationInfo = packageManager.getApplicationInfo(packageName, 0)
            packageManager.getApplicationLabel(applicationInfo)?.toString()
                ?.takeIf { it.isNotBlank() }
                ?: packageName
        } catch (_: PackageManager.NameNotFoundException) {
            packageName
        }
    }

    private fun readCharSequence(bundle: Bundle?, key: String): String? =
        bundle?.getCharSequence(key)?.toString()?.takeIf { it.isNotBlank() }

    private fun normalizeExtras(bundle: Bundle?): Map<String, String> {
        if (bundle == null) {
            return emptyMap()
        }

        val normalizedExtras = linkedMapOf<String, String>()

        bundle.keySet()
            .sorted()
            .forEach { key ->
                if (topLevelExtraKeys.contains(key)) {
                    return@forEach
                }

                val normalizedValue = normalizeExtraValue(bundle.get(key)) ?: return@forEach
                normalizedExtras[key] = normalizedValue
            }

        return normalizedExtras
    }

    private fun normalizeExtraValue(value: Any?): String? =
        when (value) {
            null -> null
            is CharSequence -> value.toString()
            is String -> value
            is Boolean,
            is Int,
            is Long,
            is Float,
            is Double -> value.toString()
            is BooleanArray -> value.joinToString(separator = " | ")
            is IntArray -> value.joinToString(separator = " | ")
            is LongArray -> value.joinToString(separator = " | ")
            is FloatArray -> value.joinToString(separator = " | ")
            is DoubleArray -> value.joinToString(separator = " | ")
            is Array<*> -> value.mapNotNull(::normalizeExtraValue)
                .takeIf { it.isNotEmpty() }
                ?.joinToString(separator = " | ")
            is Iterable<*> -> value.mapNotNull(::normalizeExtraValue)
                .takeIf { it.isNotEmpty() }
                ?.joinToString(separator = " | ")
            else -> null
        }?.takeIf { it.isNotBlank() }
}
