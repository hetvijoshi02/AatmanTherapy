import 'package:hive/hive.dart';

class LocalStorage {
  static final box = Hive.box('appBox');

  static void save(String key, dynamic value) {
    box.put(key, value);
  }

  static dynamic get(String key) {
    return box.get(key);
  }
}