import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'my_nrf_plugin2_method_channel.dart';

abstract class MyNrfPlugin2Platform extends PlatformInterface {
  /// Constructs a MyNrfPlugin2Platform.
  MyNrfPlugin2Platform() : super(token: _token);

  static final Object _token = Object();

  static MyNrfPlugin2Platform _instance = MethodChannelMyNrfPlugin2();

  /// The default instance of [MyNrfPlugin2Platform] to use.
  ///
  /// Defaults to [MethodChannelMyNrfPlugin2].
  static MyNrfPlugin2Platform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MyNrfPlugin2Platform] when
  /// they register themselves.
  static set instance(MyNrfPlugin2Platform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
