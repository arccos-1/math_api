import 'package:hive_ce/hive.dart';
import 'package:math_api/controller/add_controller.dart';
import 'package:math_api/controller/auth_middleware.dart';
import 'package:math_api/controller/divide_controller.dart';
import 'package:math_api/controller/login_controller.dart';
import 'package:math_api/controller/multiply_controller.dart';
import 'package:math_api/controller/opcount_controller.dart';
import 'package:math_api/controller/operation_middleware.dart';
import 'package:math_api/controller/register_controller.dart';
import 'package:math_api/controller/subtract_controller.dart';
import 'package:math_api/hive/hive_adapters.dart';
import 'package:math_api/math_api.dart';

/// This type initializes an application.
///
/// Override methods in this class to set up routes and initialize services like
/// database connections. See http://www.theconduit.dev/docs/http/channel/.
class MathApiChannel extends ApplicationChannel {
  /// Initialize services in this method.
  ///
  /// Implement this method to initialize services, read values from [options]
  /// and any other initialization required before constructing [entryPoint].
  ///
  /// This method is invoked prior to [entryPoint] being accessed.
  @override
  Future prepare() async {
    logger.onRecord.listen(
        (rec) => print("$rec ${rec.error ?? ""} ${rec.stackTrace ?? ""}"));
    
    Hive.init('dbBox');
    Hive.registerAdapter(UserAdapter());
    box = await Hive.openBox('dbBox');
  }

  /// Construct the request channel.
  ///
  /// Return an instance of some [Controller] that will be the initial receiver
  /// of all [Request]s.
  ///
  /// This method is invoked after [prepare].
  @override
  Controller get entryPoint {
    final router = Router();

    router.route('/register/:username/:password').link(RegisterController.new);
    router.route('/login/:username/:password').link(LoginController.new);
    router.route('/opcount/:token').link(AuthMiddleware.new)!.link(OpcountController.new);

    router.route('/add/:first/:second/:token').link(AuthMiddleware.new)!.link(OperationMiddleware.new)!.link(AddController.new);
    router.route('/subtract/:first/:second/:token').link(AuthMiddleware.new)!.link(OperationMiddleware.new)!.link(SubtractController.new);
    router.route('/multiply/:first/:second/:token').link(AuthMiddleware.new)!.link(OperationMiddleware.new)!.link(MultiplyController.new);
    router.route('/divide/:first/:second/:token').link(AuthMiddleware.new)!.link(OperationMiddleware.new)!.link(DivideController.new);

    return router;
  }
}
