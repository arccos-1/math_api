import 'package:hive_ce/hive.dart';

class User extends HiveObject {
  User(this.username, this.password, { this.opcount = 0 });

  String username;
  String password;
  int opcount;
}