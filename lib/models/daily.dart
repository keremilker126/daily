import 'package:isar/isar.dart';

part 'daily.g.dart';

@collection
class Daily {
  Id id = Isar.autoIncrement;

  late String content;
  late DateTime date;
}
