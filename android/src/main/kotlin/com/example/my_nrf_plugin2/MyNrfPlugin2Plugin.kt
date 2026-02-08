package com.example.my_nrf_plugin2

import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MyNrfPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {

  private lateinit var channel: MethodChannel
  private val adapter: BluetoothAdapter by lazy {
    BluetoothAdapter.getDefaultAdapter()
  }

  override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(binding.binaryMessenger, "my_nrf_plugin")
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
    when (call.method) {
      "isBonded" -> {
        val mac = call.argument<String>("mac")
        if (mac == null) {
          result.error("ARG_ERROR", "MAC is null", null)
          return
        }

        val device: BluetoothDevice = adapter.getRemoteDevice(mac)
        result.success(device.bondState == BluetoothDevice.BOND_BONDED)
      }

      else -> result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }
}
