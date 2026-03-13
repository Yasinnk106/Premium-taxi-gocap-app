package com.example.taxi_service

import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val MAPS_CONFIG_CHANNEL = "gocap/maps_config"
        private const val GOOGLE_MAPS_META_DATA_KEY = "com.google.android.geo.API_KEY"
        private const val GOOGLE_MAPS_RESOURCE_NAME = "google_maps_api_key"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            MAPS_CONFIG_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getGoogleMapsConfiguration" -> result.success(getGoogleMapsConfiguration())
                "isGoogleMapsConfigured" -> {
                    val configuration = getGoogleMapsConfiguration()
                    result.success(configuration["configured"] as Boolean)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun getGoogleMapsConfiguration(): Map<String, Any?> {
        return try {
            val appInfo = packageManager.getApplicationInfo(
                packageName,
                PackageManager.GET_META_DATA,
            )
            val metaData: Bundle? = appInfo.metaData
            val manifestRawValue = metaData?.get(GOOGLE_MAPS_META_DATA_KEY)
            val managedResourceId = resources.getIdentifier(
                GOOGLE_MAPS_RESOURCE_NAME,
                "string",
                packageName,
            )
            val managedApiKey = if (managedResourceId != 0) {
                getString(managedResourceId).trim()
            } else {
                ""
            }
            val manifestApiKey = when (manifestRawValue) {
                is Int -> if (manifestRawValue != 0) getString(manifestRawValue).trim() else ""
                is String -> manifestRawValue.trim()
                else -> ""
            }

            val managedConfigured = managedApiKey.isNotBlank() && !isPlaceholderValue(managedApiKey)
            val manifestConfigured =
                manifestApiKey.isNotBlank() && !isPlaceholderValue(manifestApiKey)

            val source = when {
                manifestConfigured && manifestApiKey != managedApiKey -> "manifest"
                managedResourceId != 0 -> "resource"
                manifestConfigured -> "manifest"
                else -> null
            }
            val apiKey = when (source) {
                "manifest" -> manifestApiKey
                "resource" -> managedApiKey
                else -> ""
            }
            val isPlaceholder = isPlaceholderValue(apiKey)

            mapOf(
                "configured" to (!isPlaceholder),
                "isPlaceholder" to isPlaceholder,
                "source" to source,
            )
        } catch (_: PackageManager.NameNotFoundException) {
            mapOf(
                "configured" to false,
                "isPlaceholder" to false,
                "source" to null,
            )
        }
    }

    private fun isPlaceholderValue(value: String): Boolean {
        return value.isBlank() ||
            value.startsWith("@string/") ||
            value.contains("YOUR_", ignoreCase = true)
    }
}
