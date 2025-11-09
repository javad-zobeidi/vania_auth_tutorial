import 'package:auth_vania/app/http/form_request/auth_form_validation.dart';
import 'package:vania/authentication.dart';
import 'package:vania/http/response.dart';
import 'package:vania/route.dart';
import '../app/http/controllers/api/v1/auth_controller.dart';
import '../app/http/middleware/authenticate.dart';

class ApiRoute extends Route {
  @override
  String prefix = 'api/v1';

  @override
  void register() {
    super.register();

    Router.group(() {
      Router.post('sign-in', authController.signIn);

      Router.post('sign-up', authController.signUp);

      Router.post('verify-mail', authController.verifyEmail);
    }, prefix: 'auth');



    Router.get('user', (){
      final user = Auth().user();
      print(user);

      return Response.json(user['user']);
    }).middleware([AuthenticateMiddleware()]);
  }
}
