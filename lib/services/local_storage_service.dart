import 'package:hive_flutter/hive_flutter.dart';

import '../core/constants/storage_boxes.dart';

class LocalStorageService {
  const LocalStorageService();

  static Future<void> initialize() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox<Map>(StorageBoxes.favorites),
      Hive.openBox<Map>(StorageBoxes.downloads),
      Hive.openBox<String>(StorageBoxes.recentSearches),
      Hive.openBox<Map>(StorageBoxes.designCache),
      Hive.openBox<String>(StorageBoxes.settings),
    ]);
  }

  Box<Map> mapBox(String name) => Hive.box<Map>(name);

  Box<String> stringBox(String name) => Hive.box<String>(name);
}
