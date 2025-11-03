import 'package:math_api/math_api.dart';

Future main(List<String> args) async {
  final app = Application<MathApiChannel>();
  app.options = ApplicationOptions.fromArgs(args);
  if (app.options.isolates == 0) {
    await app.startOnCurrentIsolate();
  } else {
    await app.start(numberOfInstances: app.options.isolates);
  }
}
