package com.expensetracker.expense_tracker.notificationbridge

import io.flutter.plugin.common.EventChannel

class NotificationEventStreamHandler : EventChannel.StreamHandler {
    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
        NotificationEventRelay.attachSink(events)
    }

    override fun onCancel(arguments: Any?) {
        NotificationEventRelay.detachSink()
    }
}
