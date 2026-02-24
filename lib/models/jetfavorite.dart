import 'package:hive/hive.dart';

part 'jetfavorite.g.dart';

@HiveType(typeId: 0)
class JetFavorite extends HiveObject{
  @HiveField(0)
  String name;
  

  JetFavorite({
    required this.name
  });
}