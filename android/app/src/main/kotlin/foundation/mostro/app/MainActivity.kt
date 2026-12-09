package foundation.mostro.app

import android.os.Build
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
    }
}
