import 'package:math_api/math_api.dart';

class OpcountController extends Controller {
  OpcountController();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    final token = request.path.variables['token']!;
    final user = await box.get(token);

    return Response.ok({'result': user.opcount});
  }
}