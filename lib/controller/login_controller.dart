import 'package:math_api/math_api.dart';
import 'package:uuid/uuid.dart';

class LoginController extends Controller {
  LoginController();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    final username = request.path.variables['username']!;
    final password = request.path.variables['password']!;

    for (final user in box.toMap().entries) {
      if (username == user.value.username && password == user.value.password) {
        final token = const Uuid().v4();
        await box.delete(user.key);
        await box.put(token, user.value);
        return Response.ok({'token': token});
      }
    }

    return Response.notFound(body: {'error': 'User not found'});
  }
}