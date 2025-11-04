import 'package:get_storage/get_storage.dart';

class StorageServices {
  final GetStorage _box = GetStorage();

  void setValue(String key, dynamic value) {
    _box.write(key, value);
  }

  dynamic getValue(String key) {
    return _box.read(key);
  }

  void removeValue(String key) {
    _box.remove(key);
  }

  void clearAll() {
    _box.erase();
  }
}
