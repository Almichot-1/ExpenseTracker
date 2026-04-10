package com.expensetracker.expense_tracker.draftreminders

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel
import java.util.ArrayDeque

object ReminderTapRelay {
    private const val MAX_BUFFERED_EVENTS = 5

    private val mainHandler = Handler(Looper.getMainLooper())
    private val pendingEvents = ArrayDeque<Map<String, Any?>>()
    private var eventSink: EventChannel.EventSink? = null

    @Synchronized
    fun attachSink(sink: EventChannel.EventSink) {
        eventSink = sink

        val bufferedEvents = pendingEvents.toList()
        pendingEvents.clear()

        bufferedEvents.forEach { event ->
            emitSuccess(sink, event)
        }
    }

    @Synchronized
    fun detachSink() {
        eventSink = null
    }

    fun publish(payload: Map<String, Any?>) {
        val sink = synchronized(this) {
            val currentSink = eventSink
            if (currentSink == null) {
                if (pendingEvents.size == MAX_BUFFERED_EVENTS) {
                    pendingEvents.removeFirst()
                }
                pendingEvents.addLast(payload)
            }
            currentSink
        }

        if (sink != null) {
            emitSuccess(sink, payload)
        }
    }

    private fun emitSuccess(
        sink: EventChannel.EventSink,
        payload: Map<String, Any?>,
    ) {
        mainHandler.post {
            sink.success(payload)
        }
    }
}
