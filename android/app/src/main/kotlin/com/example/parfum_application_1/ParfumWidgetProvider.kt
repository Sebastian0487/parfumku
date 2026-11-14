package com.example.parfum_application_1

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class ParfumWidgetProvider : HomeWidgetProvider() {

    private val rowIds = intArrayOf(R.id.widget_row0, R.id.widget_row1, R.id.widget_row2)

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.parfum_widget)
            views.setOnClickPendingIntent(
                R.id.widget_title,
                HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
            )

            val count = readInt(widgetData, "count")
            views.setViewVisibility(R.id.widget_empty, if (count == 0) View.VISIBLE else View.GONE)

            for ((i, rowId) in rowIds.withIndex()) {
                if (i >= count) {
                    views.setViewVisibility(rowId, View.GONE)
                    continue
                }
                val bottleId = readInt(widgetData, "row${i}_id")
                val name = widgetData.getString("row${i}_name", "") ?: ""
                val today = readInt(widgetData, "row${i}_today")
                views.setViewVisibility(rowId, View.VISIBLE)
                views.setTextViewText(rowId, "$name · hari ini ${today}×")
                views.setOnClickPendingIntent(
                    rowId,
                    HomeWidgetBackgroundIntent.getBroadcast(
                        context,
                        Uri.parse("parfumku://spray?bottle=$bottleId"),
                    ),
                )
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }

    private fun readInt(prefs: SharedPreferences, key: String): Int {
        val value = prefs.all[key] ?: return 0
        return when (value) {
            is Int -> value
            is Long -> value.toInt()
            is String -> value.toIntOrNull() ?: 0
            else -> 0
        }
    }
}
