package com.example.boshra

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Build
import android.os.SystemClock
import android.text.format.DateFormat
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import java.util.Date

class NextPrayerWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(ctx: Context, mgr: AppWidgetManager, ids: IntArray, p: SharedPreferences) {
        for (id in ids) {
            val v = RemoteViews(ctx.packageName, R.layout.widget_next_prayer)
            v.setOnClickPendingIntent(R.id.root, WidgetCommon.launch(ctx))
            WidgetCommon.applyDirection(v, R.id.root, p)

            val enabled = p.getBoolean("w_enabled", true)
            val next = if (enabled) WidgetCommon.nextPrayer(p) else null
            val show = if (enabled && next != null) View.VISIBLE else View.GONE
            v.setViewVisibility(R.id.content, show)
            v.setViewVisibility(R.id.off, if (show == View.VISIBLE) View.GONE else View.VISIBLE)
            v.setTextViewText(R.id.off, if (enabled) "" else (p.getString("w_s_off", "") ?: ""))

            if (next != null) {
                v.setTextViewText(R.id.label, p.getString("w_s_next", "") ?: "")
                v.setTextViewText(R.id.name, WidgetCommon.names(p)[next.first])
                v.setTextViewText(R.id.time, DateFormat.getTimeFormat(ctx).format(Date(next.second)))
                val base = SystemClock.elapsedRealtime() + (next.second - System.currentTimeMillis())
                v.setChronometer(R.id.countdown, base, null, true)
                if (Build.VERSION.SDK_INT >= 24) v.setChronometerCountDown(R.id.countdown, true)
            }
            mgr.updateAppWidget(id, v)
        }
        WidgetCommon.scheduleRefresh(ctx, NextPrayerWidgetProvider::class.java, p)
    }
}
