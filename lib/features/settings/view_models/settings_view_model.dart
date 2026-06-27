import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class SettingsViewModel extends ChangeNotifier {
  final _box = Hive.box('settingsBox');

  bool get isEcoModeOn {
    //ecomodeというkeyのなかにある情報を取得、keyが無効の場合はtrueを返す
    return _box.get('ecoMode', defaultValue: true);
  }

  void setEcoMode(bool isOn) {
    //ecomodeという場所にisOn(True or False)を返す
    _box.put('ecoMode', isOn);

    notifyListeners();
  }
}
