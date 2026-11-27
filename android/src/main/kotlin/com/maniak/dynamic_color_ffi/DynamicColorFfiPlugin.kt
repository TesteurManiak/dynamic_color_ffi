package com.maniak.dynamic_color_ffi

import android.content.res.Resources
import android.os.Build
import androidx.annotation.RequiresApi
import com.google.android.material.color.DynamicColors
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

    override fun getCorePalette(): IntArray? {
        if (DynamicColors.isDynamicColorAvailable()) {
            return getColorPalette(binding.applicationContext.resources)
        }
        return null
    }

    override fun getTonalPalettes(): IntArray? {
        if (DynamicColors.isDynamicColorAvailable()) {
            return getTonalPalette(binding.applicationContext.resources)
        }
        return null
    }

    override fun isDynamicColorAvailable(): Boolean {
        return DynamicColors.isDynamicColorAvailable()
    }

    @RequiresApi(Build.VERSION_CODES.S)
    private fun getTonalPalette(resources: Resources): IntArray {
        return getColorPalette(resources) + if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            intArrayOf(
                // Error tonal palette.
                resources.getColor(android.R.color.system_error_1000, null),
                resources.getColor(android.R.color.system_error_900, null),
                resources.getColor(android.R.color.system_error_800, null),
                resources.getColor(android.R.color.system_error_700, null),
                resources.getColor(android.R.color.system_error_600, null),
                resources.getColor(android.R.color.system_error_500, null),
                resources.getColor(android.R.color.system_error_400, null),
                resources.getColor(android.R.color.system_error_300, null),
                resources.getColor(android.R.color.system_error_200, null),
                resources.getColor(android.R.color.system_error_100, null),
                resources.getColor(android.R.color.system_error_50, null),
                resources.getColor(android.R.color.system_error_10, null),
                resources.getColor(android.R.color.system_error_0, null),
            )
        } else {
            intArrayOf()
        }
    }

    @RequiresApi(Build.VERSION_CODES.S)
    private fun getColorPalette(resources: Resources): IntArray {
        return intArrayOf(
            // Primary tonal palette.
            resources.getColor(android.R.color.system_accent1_1000, null),
            resources.getColor(android.R.color.system_accent1_900, null),
            resources.getColor(android.R.color.system_accent1_800, null),
            resources.getColor(android.R.color.system_accent1_700, null),
            resources.getColor(android.R.color.system_accent1_600, null),
            resources.getColor(android.R.color.system_accent1_500, null),
            resources.getColor(android.R.color.system_accent1_400, null),
            resources.getColor(android.R.color.system_accent1_300, null),
            resources.getColor(android.R.color.system_accent1_200, null),
            resources.getColor(android.R.color.system_accent1_100, null),
            resources.getColor(android.R.color.system_accent1_50, null),
            resources.getColor(android.R.color.system_accent1_10, null),
            resources.getColor(android.R.color.system_accent1_0, null),
            // Secondary tonal palette.
            resources.getColor(android.R.color.system_accent2_1000, null),
            resources.getColor(android.R.color.system_accent2_900, null),
            resources.getColor(android.R.color.system_accent2_800, null),
            resources.getColor(android.R.color.system_accent2_700, null),
            resources.getColor(android.R.color.system_accent2_600, null),
            resources.getColor(android.R.color.system_accent2_500, null),
            resources.getColor(android.R.color.system_accent2_400, null),
            resources.getColor(android.R.color.system_accent2_300, null),
            resources.getColor(android.R.color.system_accent2_200, null),
            resources.getColor(android.R.color.system_accent2_100, null),
            resources.getColor(android.R.color.system_accent2_50, null),
            resources.getColor(android.R.color.system_accent2_10, null),
            resources.getColor(android.R.color.system_accent2_0, null),
            // Tertiary tonal palette.
            resources.getColor(android.R.color.system_accent3_1000, null),
            resources.getColor(android.R.color.system_accent3_900, null),
            resources.getColor(android.R.color.system_accent3_800, null),
            resources.getColor(android.R.color.system_accent3_700, null),
            resources.getColor(android.R.color.system_accent3_600, null),
            resources.getColor(android.R.color.system_accent3_500, null),
            resources.getColor(android.R.color.system_accent3_400, null),
            resources.getColor(android.R.color.system_accent3_300, null),
            resources.getColor(android.R.color.system_accent3_200, null),
            resources.getColor(android.R.color.system_accent3_100, null),
            resources.getColor(android.R.color.system_accent3_50, null),
            resources.getColor(android.R.color.system_accent3_10, null),
            resources.getColor(android.R.color.system_accent3_0, null),
            // Neutral tonal palette.
            resources.getColor(android.R.color.system_neutral1_1000, null),
            resources.getColor(android.R.color.system_neutral1_900, null),
            resources.getColor(android.R.color.system_neutral1_800, null),
            resources.getColor(android.R.color.system_neutral1_700, null),
            resources.getColor(android.R.color.system_neutral1_600, null),
            resources.getColor(android.R.color.system_neutral1_500, null),
            resources.getColor(android.R.color.system_neutral1_400, null),
            resources.getColor(android.R.color.system_neutral1_300, null),
            resources.getColor(android.R.color.system_neutral1_200, null),
            resources.getColor(android.R.color.system_neutral1_100, null),
            resources.getColor(android.R.color.system_neutral1_50, null),
            resources.getColor(android.R.color.system_neutral1_10, null),
            resources.getColor(android.R.color.system_neutral1_0, null),
            // Neutral variant tonal palette.
            resources.getColor(android.R.color.system_neutral2_1000, null),
            resources.getColor(android.R.color.system_neutral2_900, null),
            resources.getColor(android.R.color.system_neutral2_800, null),
            resources.getColor(android.R.color.system_neutral2_700, null),
            resources.getColor(android.R.color.system_neutral2_600, null),
            resources.getColor(android.R.color.system_neutral2_500, null),
            resources.getColor(android.R.color.system_neutral2_400, null),
            resources.getColor(android.R.color.system_neutral2_300, null),
            resources.getColor(android.R.color.system_neutral2_200, null),
            resources.getColor(android.R.color.system_neutral2_100, null),
            resources.getColor(android.R.color.system_neutral2_50, null),
            resources.getColor(android.R.color.system_neutral2_10, null),
            resources.getColor(android.R.color.system_neutral2_0, null),
        )
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        DynamicColorFfiPluginApiRegistrar().unregister(this, binding)
    }
}
