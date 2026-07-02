import 'package:hive_flutter/hive_flutter.dart';

class HiveService {

  static const String boxName = "mangaBox";

  static Future<Box> openBox() async {

    if (!Hive.isBoxOpen(boxName)) {
      return await Hive.openBox(boxName);
    }

    return Hive.box(boxName);
  }
}