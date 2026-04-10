package com.expensetracker.expense_tracker.notificationbridge

import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.content.pm.ResolveInfo
import android.graphics.Bitmap
import android.graphics.Bitmap.CompressFormat
import android.os.Build
import androidx.core.graphics.drawable.toBitmap
import java.io.ByteArrayOutputStream
import java.util.Locale

class InstalledAppsReader(private val context: Context) {
    fun getInstalledApps(): List<Map<String, Any?>> {
        val packageManager = context.packageManager

        return queryLauncherActivities(packageManager)
            .distinctBy { it.activityInfo.packageName }
            .map { resolveInfo ->
                val packageName = resolveInfo.activityInfo.packageName
                val label = resolveInfo.loadLabel(packageManager)?.toString()
                    ?.takeIf { it.isNotBlank() }
                    ?: packageName
                val applicationInfo = resolveInfo.activityInfo.applicationInfo

                mapOf(
                    "packageName" to packageName,
                    "appLabel" to label,
                    "isLikelyFinanceApp" to isLikelyFinanceApp(
                        label = label,
                        packageName = packageName,
                        applicationInfo = applicationInfo,
                    ),
                    "isSystemApp" to isSystemApp(applicationInfo),
                    "iconBytes" to loadIconBytes(resolveInfo, packageManager),
                )
            }
            .sortedWith(
                compareByDescending<Map<String, Any?>> { it["isLikelyFinanceApp"] as? Boolean == true }
                    .thenBy { (it["appLabel"] as? String)?.lowercase(Locale.US) ?: "" },
            )
    }

    @Suppress("DEPRECATION")
    private fun queryLauncherActivities(packageManager: PackageManager): List<ResolveInfo> {
        val launcherIntent = Intent(Intent.ACTION_MAIN).apply {
            addCategory(Intent.CATEGORY_LAUNCHER)
        }

        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            packageManager.queryIntentActivities(
                launcherIntent,
                PackageManager.ResolveInfoFlags.of(0),
            )
        } else {
            packageManager.queryIntentActivities(launcherIntent, 0)
        }
    }

    private fun isLikelyFinanceApp(
        label: String,
        packageName: String,
        applicationInfo: ApplicationInfo,
    ): Boolean {
        val normalized = "$label $packageName".lowercase(Locale.US)
        return FINANCE_KEYWORDS.any { keyword -> normalized.contains(keyword) } ||
            hasFinanceLikeClassName(applicationInfo)
    }

    private fun isSystemApp(applicationInfo: ApplicationInfo): Boolean {
        val flags = applicationInfo.flags
        return flags and ApplicationInfo.FLAG_SYSTEM != 0 ||
            flags and ApplicationInfo.FLAG_UPDATED_SYSTEM_APP != 0
    }

    private fun loadIconBytes(
        resolveInfo: ResolveInfo,
        packageManager: PackageManager,
    ): ByteArray? {
        val drawable = resolveInfo.loadIcon(packageManager) ?: return null
        val bitmap = drawable.toBitmap(width = ICON_SIZE_PX, height = ICON_SIZE_PX)
        val stream = ByteArrayOutputStream()
        val wasCompressed = bitmap.compress(CompressFormat.PNG, 100, stream)
        if (!wasCompressed) {
            return null
        }

        return stream.toByteArray()
    }

    private companion object {
        const val ICON_SIZE_PX = 96
        val FINANCE_KEYWORDS = listOf(
            "bank",
            "wallet",
            "money",
            "pay",
            "payment",
            "cash",
            "credit",
            "debit",
            "finance",
            "transfer",
            "momo",
            "mpesa",
            "telebirr",
        )
    }

    private fun hasFinanceLikeClassName(applicationInfo: ApplicationInfo): Boolean {
        val className = applicationInfo.className?.lowercase(Locale.US) ?: return false
        return FINANCE_KEYWORDS.any { keyword -> className.contains(keyword) }
    }
}
