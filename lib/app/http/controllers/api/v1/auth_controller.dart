import 'package:auth_vania/app/repositories/auth_repository.dart';
import 'package:vania/authentication.dart';
import 'package:vania/http/controller.dart';
import 'package:vania/http/request.dart';
import 'package:vania/http/response.dart';
import 'package:vania/vania.dart';

import '../../../form_request/auth_form_validation.dart';

class AuthController extends Controller {
  final AuthRepository _authRepository = AuthRepository();
  Future<Response> signIn(Request request) async {
    await request.validate(AuthFormValidation());
    print(request.all());
    try {
      Map<String,dynamic> result = await _authRepository.signIn(request.all());
      final token =
          await Auth().login({"id":result['_id'].oid,'email':result['email']}).createToken(
        customToken: true,
        expiresIn: Duration(days: 30),
        withRefreshToken: true,
      );

      return Response.json(
          {'user': result, 'token': token, 'status': 'success'});
    } on ArgumentError catch (e) {
      return Response.json({'message': e.message, 'status': 'Error'},
          int.parse(e.name ?? '400'));
    }
  }

  Future<Response> signUp(Request request) async {
    await request.validate(AuthFormValidation());

    try {
      await _authRepository.signUp(request.all());
    } on ArgumentError catch (e) {
      return Response.json({'message': e.message, 'status': 'Error'},
          int.parse(e.name ?? '400'));
    }

    return Response.json({
      'message': 'کد تایید به ایمیل شما ارسال شد.',
      'status': 'success',
    }, 201);
  }

  Future<Response> verifyEmail(Request request) async {
    await request.validate([field('email').required().email(), field('otp').required().integer()]);

    try {
      await _authRepository.verifyEmail(request.all());
    } on ArgumentError catch (e) {
      return Response.json({'message': e.message, 'status': 'Error'},
          int.parse(e.name ?? '400'));
    }

    return Response.json({
      'messages': 'ایمیل شما تایید شد میتوانید وارد شوید.',
      'status': 'success'
    });
  }
}

final AuthController authController = AuthController();
