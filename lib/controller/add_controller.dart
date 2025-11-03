import 'package:math_api/math_api.dart';

class AddController extends Controller {
  AddController();

  @override
  Future<RequestOrResponse> handle(Request request) async {
    int first, second;

    try {
      first = int.parse(request.path.variables['first'] ?? '0');
      second = int.parse(request.path.variables['second'] ?? '0');
    } catch (e) {
        return Response.badRequest(body: {'error': "Can't parse values"});
    }
    

    return Response.ok({'result': first + second});
  }
}