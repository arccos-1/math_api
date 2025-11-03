import 'package:math_api/math_api.dart';
import 'package:math_api/model/user.dart';

class OperationMiddleware extends Controller {
  OperationMiddleware();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    final token = request.path.variables['token']!;
    
    final user = await box.get(token);
    await box.put(token, User(user.username, user.password, opcount: user.opcount + 1));

    return request;
  }
}