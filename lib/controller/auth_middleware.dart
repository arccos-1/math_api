import 'package:math_api/math_api.dart';

class AuthMiddleware extends Controller {
  AuthMiddleware();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    final token = request.path.variables['token']!;

    if (!box.containsKey(token)) {
      return Response.forbidden(body: {'error': 'Token does not exists'});
    }

    return request;
  }
}