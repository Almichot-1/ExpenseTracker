package com.expensetracker.expense_tracker.draftreminders

import android.app.Activity
import android.content.Context
import android.content.Intent
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class ReminderNotificationPlugin(
    context: Context,
    messenger: BinaryMessenger,
    private val activityProvider: () -> Activity?,
) : MethodChannel.MethodCallHandler {
    private val applicationContext = context.applicationContext
    private val draftReminderNotifier = DraftReminderNotifier(applicationContext)
    private val methodChannel = MethodChannel(
        messenger,
        ReminderNotificationChannels.METHOD_CHANNEL,
    )
    private val eventChannel = EventChannel(
        messenger,
        ReminderNotificationChannels.EVENT_CHANNEL,
    )
    private val eventStreamHandler = ReminderTapStreamHandler()

    init {
        methodChannel.setMethodCallHandler(this)
        eventChannel.setStreamHandler(eventStreamHandler)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "postDraftReminderNotification" -> {
                result.success(draftReminderNotifier.postDraftReminder(call.arguments))
            }

            else -> result.notImplemented()
        }
    }

    fun handleIntent(intent: Intent?) {
        val payload = ReminderTapPayload.fromIntent(intent) ?: return
        ReminderTapRelay.publish(payload)
    }

    fun dispose() {
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)
    }
}
