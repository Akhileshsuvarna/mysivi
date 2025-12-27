import 'package:fluttertoast/fluttertoast.dart';

class DoubleBackExit {
  static DateTime? _currentBackPressTime;

  static Future<bool> didPopRoute() async {
    DateTime now = DateTime.now();
    if (_currentBackPressTime == null || 
        now.difference(_currentBackPressTime!) > const Duration(seconds: 2)) {
      _currentBackPressTime = now;
      Fluttertoast.showToast(msg: "Press back again to exit");
      return false;
    }
    return true;
  }
}
