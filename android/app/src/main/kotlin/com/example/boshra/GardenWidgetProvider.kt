package com.example.boshra

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class GardenWidgetProvider : HomeWidgetProvider() {
    private val trees = intArrayOf(R.id.tree0, R.id.tree1, R.id.tree2, R.id.tree3, R.id.tree4)
    private val labels = intArrayOf(R.id.pname0, R.id.pname1, R.id.pname2, R.id.pname3, R.id.pname4)
    private val checks = intArrayOf(R.id.chk0, R.id.chk1, R.id.chk2, R.id.chk3, R.id.chk4)

    override fun onUpdate(ctx: Context, mgr: AppWidgetManager, ids: IntArray, p: SharedPreferences) {
        for (id in ids) {
            val v = RemoteViews(ctx.packageName, R.layout.widget_garden)
            v.setOnClickPendingIntent(R.id.root, WidgetCommon.launch(ctx))
            WidgetCommon.applyDirection(v, R.id.root, p)

            val enabled = p.getBoolean("w_enabled", true)
            v.setViewVisibility(R.id.content, if (enabled) View.VISIBLE else View.GONE)
            v.setViewVisibility(R.id.off, if (enabled) View.GONE else View.VISIBLE)
            v.setTextViewText(R.id.off, if (enabled) "" else (p.getString("w_s_off", "") ?: ""))

            if (enabled) {
                // The saved bit-mask belongs to a specific day; a new day starts with empty trees.
                val sameDay = p.getString("w_done_day", "") == WidgetCommon.dayKey()
                val done = if (sameDay) WidgetCommon.int(p, "w_done") else 0
                val streak = WidgetCommon.int(p, "w_streak")
                val names = WidgetCommon.names(p)
                val nextIdx = WidgetCommon.nextPrayer(p)?.first ?: -1
                var count = 0
                for (i in 0 until 5) {
                    val ok = (done shr i) and 1 == 1
                    if (ok) count++
                    v.setTextViewText(trees[i], if (ok) "\uD83C\uDF33" else "\uD83C\uDF31")
                    v.setTextViewText(labels[i], names[i])
                    v.setTextColor(labels[i], if (i == nextIdx) WidgetCommon.ACCENT else WidgetCommon.MUTED)
                    v.setTextViewText(checks[i], if (ok) "\u2713" else "\u25CB")
                    v.setTextColor(checks[i], if (ok) WidgetCommon.GREEN else 0x66FFFFFF)
                }
                v.setTextViewText(R.id.title, p.getString("w_s_garden", "") ?: "")
                v.setTextViewText(R.id.count, "$count/5")
                v.setViewVisibility(R.id.streak, if (streak > 0) View.VISIBLE else View.GONE)
                v.setTextViewText(R.id.streak, "\uD83D\uDD25 $streak")
            }
            mgr.updateAppWidget(id, v)
        }
        WidgetCommon.scheduleRefresh(ctx, GardenWidgetProvider::class.java, p)
    }
}
