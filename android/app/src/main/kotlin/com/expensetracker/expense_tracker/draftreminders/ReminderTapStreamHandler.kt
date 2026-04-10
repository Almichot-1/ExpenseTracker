package com.expensetracker.expense_tracker.draftreminders

import io.flutter.plugin.common.EventChannel

class ReminderTapStreamHandler : EventChannel.StreamHandler {
    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
        ReminderTapRelay.attachSink(events)
    }

    override fun onCancel(arguments: Any?) {
        ReminderTapRelay.detachSink()
    }
}
