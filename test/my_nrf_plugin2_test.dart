import 'package:flutter_test/flutter_test.dart';
import 'package:my_nrf_plugin2/my_nrf_plugin2.dart';
import 'package:my_nrf_plugin2/my_nrf_plugin2_platform_interface.dart';
import 'package:my_nrf_plugin2/my_nrf_plugin2_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMyNrfPlugin2Platform
    with MockPlatformInterfaceMixin
    implements MyNrfPlugin2Platform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final MyNrfPlugin2Platform initialPlatform = MyNrfPlugin2Platform.instance;

  test('$MethodChannelMyNrfPlugin2 is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelMyNrfPlugin2>());
  });

  test('getPlatformVersion', () async {
    MyNrfPlugin2 myNrfPlugin2Plugin = MyNrfPlugin2();
    MockMyNrfPlugin2Platform fakePlatform = MockMyNrfPlugin2Platform();
    MyNrfPlugin2Platform.instance = fakePlatform;

    expect(await myNrfPlugin2Plugin.getPlatformVersion(), '42');
  });
}
