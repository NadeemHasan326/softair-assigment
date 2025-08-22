
class Utils {
  static bool _showfromPlugin = true;

  static void updateBottomNavigatioBar({required bool showfromPlugin}) {
    _showfromPlugin = showfromPlugin;
  }

  bool get showBottomNavigationBarFromPlugin => _showfromPlugin;
}
