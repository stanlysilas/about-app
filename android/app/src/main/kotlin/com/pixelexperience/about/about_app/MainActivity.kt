package org.rom.about

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "about_app/device"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call,
                result ->
            if (call.method == "getDeviceInfo") {

                val data =
                        mapOf(
                                "device" to Build.MODEL,
                                "manufacturer" to Build.MANUFACTURER,
                                "androidVersion" to Build.VERSION.RELEASE,
                                "sdk" to Build.VERSION.SDK_INT,
                                "buildId" to Build.DISPLAY,
                                "hardware" to Build.HARDWARE,
                                "fingerprint" to Build.FINGERPRINT,
                                "brand" to Build.BRAND,
                                "product" to Build.PRODUCT,
                                "romDisplayId" to getSystemProperty("ro.build.display.id"),
                                "romVersion" to getSystemProperty("ro.build.version.incremental"),
                                "lineageVersion" to getSystemProperty("ro.lineage.version"),
                                "pixelVersion" to getSystemProperty("ro.pixel.version"),
                                "modVersion" to getSystemProperty("ro.modversion"),
                                "experience" to
                                        getSystemProperty("ro.build.version.release_or_codename")
                        )

                result.success(data)
            } else {
                result.notImplemented()
            }
        }
    }

    private fun getSystemProperty(key: String): String {
        return try {
            val clazz = Class.forName("android.os.SystemProperties")
            val method = clazz.getMethod("get", String::class.java)
            method.invoke(null, key) as String
        } catch (e: Exception) {
            ""
        }
    }
}
