
import 'my_nrf_plugin2_platform_interface.dart';

class MyNrfPlugin2 {
  Future<String?> getPlatformVersion() {
    return MyNrfPlugin2Platform.instance.getPlatformVersion();
  }
}
