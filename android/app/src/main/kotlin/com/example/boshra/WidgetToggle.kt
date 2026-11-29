package com.example.boshra

import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Lets the settings switch really REMOVE the widgets: a disabled provider disappears from the
 * launcher's widget picker and from the home screen. Re-enabling brings it back to the picker.
 */
object WidgetToggle {
    fun register(engine: FlutterEngine, ctx: Context) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "boshra/widget_toggle")
            .setMethodCallHandler { call, result ->
                if (call.method != "setEnabled") return@setMethodCallHandler result.notImplemented()
                val enabled = call.argument<Boolean>("enabled") ?: true
                val state = if (enabled) PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                            else PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                listOf(NextPrayerWidgetProvider::class.java, GardenWidgetProvider::class.java).forEach {
                    ctx.packageManager.setComponentEnabledSetting(
                        ComponentName(ctx, it), state, PackageManager.DONT_KILL_APP
                    )
                }
                result.success(true)
            }
    }
}
