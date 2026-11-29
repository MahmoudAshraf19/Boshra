package com.example.boshra

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import java.util.Calendar

/** Shared helpers for both widgets. Everything is read from the data the Flutter app pushed. */
object WidgetCommon {
    const val ACCENT = 0xFFD98A52.toInt()
    const val MUTED = 0xB3FFFFFF.toInt()
    const val GREEN = 0xFF6FCF7F.toInt()

    fun launch(ctx: Context): PendingIntent {
        val i = ctx.packageManager.getLaunchIntentForPackage(ctx.packageName) ?: Intent()
        return PendingIntent.getActivity(
            ctx, 0, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    fun int(p: SharedPreferences, key: String, def: Int = 0): Int = try {
        p.getInt(key, def)
    } catch (e: ClassCastException) {
        try { p.getLong(key, def.toLong()).toInt() } catch (e2: Exception) { def }
    }

    fun dayKey(): String {
        val c = Calendar.getInstance()
        return String.format("%04d-%02d-%02d", c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH))
    }

    /** RTL languages (ar/fa/ur) mirror the layout, like the app does. */
    fun applyDirection(v: RemoteViews, rootId: Int, p: SharedPreferences) {
        val rtl = p.getBoolean("w_rtl", false)
        v.setInt(rootId, "setLayoutDirection", if (rtl) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR)
    }

    /** Returns (prayerIndex 0..4, epochMillis) of the first prayer after now, or null. */
    fun nextPrayer(p: SharedPreferences, now: Long = System.currentTimeMillis()): Pair<Int, Long>? {
        val raw = p.getString("w_times", null) ?: return null
        val list = raw.split(",").mapNotNull { it.trim().toLongOrNull() }
        for ((i, t) in list.withIndex()) if (t > now) return Pair(i % 5, t)
        return null
    }

    fun names(p: SharedPreferences): List<String> {
        val n = (p.getString("w_names", "") ?: "").split("|")
        return if (n.size == 5) n else listOf("Fajr", "Dhuhr", "Asr", "Maghrib", "Isha")
    }

    /** Redraw at the next prayer (countdown reaches zero) or at midnight, whichever is first. */
    fun scheduleRefresh(ctx: Context, provider: Class<*>, p: SharedPreferences) {
        val now = System.currentTimeMillis()
        val mid = Calendar.getInstance().apply {
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0); set(Calendar.MINUTE, 0); set(Calendar.SECOND, 5)
        }.timeInMillis
        val at = minOf(nextPrayer(p, now)?.second?.plus(1500) ?: mid, mid)
        val ids = AppWidgetManager.getInstance(ctx).getAppWidgetIds(ComponentName(ctx, provider))
        if (ids.isEmpty()) return
        val i = Intent(ctx, provider).apply {
            action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
            putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        }
        val pi = PendingIntent.getBroadcast(
            ctx, provider.name.hashCode(), i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        (ctx.getSystemService(Context.ALARM_SERVICE) as AlarmManager)
            .setAndAllowWhileIdle(AlarmManager.RTC, at, pi) // inexact: needs no special permission
    }

    // ---------------------------------------------------------------- native "I prayed" hook
    private const val HW_PREFS = "HomeWidgetPreferences" // file used by the home_widget plugin
    private const val FLUTTER_PREFS = "FlutterSharedPreferences"

    /** Called by PrayerTrackerNative when the notification button marks a prayer (app may be closed). */
    fun onPrayerMarked(ctx: Context, date: String, idx: Int) {
        if (date != dayKey()) return
        val hp = ctx.getSharedPreferences(HW_PREFS, Context.MODE_PRIVATE)
        if (!hp.getBoolean("w_enabled", true)) return
        val sameDay = hp.getString("w_done_day", "") == date
        val done = (if (sameDay) int(hp, "w_done") else 0) or (1 shl idx)
        hp.edit().putInt("w_done", done).putString("w_done_day", date)
            .putInt("w_streak", streakAll(ctx)).apply()
        broadcastUpdate(ctx, GardenWidgetProvider::class.java)
    }

    /** Consecutive days with all five prayers (today counts only once it is complete). */
    private fun streakAll(ctx: Context): Int {
        val raw = ctx.getSharedPreferences(FLUTTER_PREFS, Context.MODE_PRIVATE)
            .getString("flutter.tracker_v1", "{}") ?: "{}"
        val j = try { org.json.JSONObject(raw) } catch (_: Exception) { return 0 }
        val c = Calendar.getInstance()
        fun key() = String.format("%04d-%02d-%02d", c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH))
        if (j.optInt(key(), 0) != 31) c.add(Calendar.DAY_OF_YEAR, -1)
        var n = 0
        while (j.optInt(key(), 0) == 31 && n < 400) { n++; c.add(Calendar.DAY_OF_YEAR, -1) }
        return n
    }

    fun broadcastUpdate(ctx: Context, provider: Class<*>) {
        val ids = AppWidgetManager.getInstance(ctx).getAppWidgetIds(ComponentName(ctx, provider))
        if (ids.isEmpty()) return
        ctx.sendBroadcast(Intent(ctx, provider).apply {
            action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
            putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        })
    }
}
