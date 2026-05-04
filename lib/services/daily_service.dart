import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/daily.dart';

class DailyService {
  static late Isar _isar;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open([DailySchema], directory: dir.path);
  }

  static Future<void> addDaily(String content) async {
    final daily = Daily()
      ..content = content
      ..date = DateTime.now();

    await _isar.writeTxn(() async {
      await _isar.dailys.put(daily);
    });
  }

  static Future<List<Daily>> getAllDaily() async {
    return await _isar.dailys.where().sortByDateDesc().findAll();
  }

  static Future<Daily?> getDailyById(int id) async {
    return await _isar.dailys.get(id);
  }
}
