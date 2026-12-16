package foundation.mostro.app

import android.content.Intent
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Which app installed this one, for the update notice
        // (lib/core/install_source.dart): a store's package name, or null for
        // an APK the user opened. Reading it for our own package needs no
        // permission.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, INSTALL_SOURCE_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "installerPackage" -> result.success(installerPackage())
                    else -> result.notImplemented()
                }
            }
        // The system's date and time page, for the notice about a wrong
        // device clock (lib/core/date_settings.dart).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DATE_SETTINGS_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "open" ->
                        runCatching { startActivity(Intent(Settings.ACTION_DATE_SETTINGS)) }
                            .onSuccess { result.success(null) }
                            .onFailure { result.error("unavailable", it.message, null) }
                    else -> result.notImplemented()
                }
            }
    }

    private fun installerPackage(): String? = runCatching {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            packageManager.getInstallSourceInfo(packageName).installingPackageName
        } else {
            @Suppress("DEPRECATION")
            packageManager.getInstallerPackageName(packageName)
        }
    }.getOrNull()

    private companion object {
        const val INSTALL_SOURCE_CHANNEL = "foundation.mostro.app/install_source"
        const val DATE_SETTINGS_CHANNEL = "foundation.mostro.app/date_settings"
    }
}
