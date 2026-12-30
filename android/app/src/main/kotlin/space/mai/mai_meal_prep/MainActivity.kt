package space.mai.mai_meal_prep

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import space.mai.mai_meal_prep.widgets.MealPrepWidgets
import space.mai.mai_meal_prep.widgets.WidgetLinks
import space.mai.mai_meal_prep.widgets.WidgetStore

class MainActivity : FlutterActivity() {
    private var widgetChannel: MethodChannel? = null
    private var initialLinkTaken = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Schlüssel der verschlüsselten Datenbank (Android Keystore).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DatabaseKeyChannel.NAME)
            .setMethodCallHandler(DatabaseKeyChannel(applicationContext))
        // Homescreen-Widgets: Stand aus der App, auf dem Homescreen
        // Abgehaktes, Link beim Öffnen über ein Widget.
        widgetChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "mai/widgets").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "update" -> {
                        val json = call.arguments as? String
                        if (json != null) {
                            WidgetStore.saveSnapshot(applicationContext, json)
                            MealPrepWidgets.refreshAll(applicationContext)
                        }
                        result.success(null)
                    }
                    "pending" -> result.success(WidgetStore.pendingJson(applicationContext))
                    "clearPending" -> {
                        (call.arguments as? String)?.let {
                            WidgetStore.clearPending(applicationContext, it)
                        }
                        result.success(null)
                    }
                    "initialLink" -> {
                        val link = if (initialLinkTaken) null else widgetLink(intent)
                        initialLinkTaken = true
                        result.success(link)
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        widgetLink(intent)?.let { widgetChannel?.invokeMethod("open", it) }
    }

    private fun widgetLink(intent: Intent?): String? =
        intent?.data?.takeIf { it.scheme == WidgetLinks.SCHEME }?.toString()
}
