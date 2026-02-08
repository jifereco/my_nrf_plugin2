import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'my_nrf_plugin2_platform_interface.dart';

/// An implementation of [MyNrfPlugin2Platform] that uses method channels.
class MethodChannelMyNrfPlugin2 extends MyNrfPlugin2Platform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('my_nrf_plugin2');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
