import 'package:hive_ce/hive.dart';
import 'package:math_api/model/user.dart';

@GenerateAdapters([AdapterSpec<User>()])
part 'hive_adapters.g.dart';