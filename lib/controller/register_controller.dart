import 'package:math_api/math_api.dart';
import 'package:math_api/model/user.dart';
import 'package:uuid/uuid.dart';

class RegisterController extends Controller {
  RegisterController();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    final username = request.path.variables['username']!;
    final password = request.path.variables['password']!;
    final token = const Uuid().v4();

    for (final user in box.values)
      if (username == user.username)
        return Response.conflict(body: {'error': 'User already exists'});

    await box.put(token, User(username, password));

    return Response.ok({'token': token}); 
  }
}