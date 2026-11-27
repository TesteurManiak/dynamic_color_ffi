package com.maniak.dynamic_color_ffi

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** DynamicColorFfiPlugin */
class DynamicColorFfiPlugin :
    FlutterPlugin,
    DynamicColorFfiPluginApi {
    private lateinit var binding: FlutterPlugin.FlutterPluginBinding

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        this.binding = flutterPluginBinding
        DynamicColorFfiPluginApiRegistrar().register(this, binding)
    }

    override fun getPlatformVersion(): String = "Android ${android.os.Build.VERSION.RELEASE}"

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        DynamicColorFfiPluginApiRegistrar().unregister(this, binding)
    }
}
