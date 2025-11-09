import 'package:vania/http/form_validation.dart';
import 'package:vania/vania.dart';

class AuthFormValidation extends FormValidation{
  @override
  rules() {
    return [
      field('email').required().email(),
      field('password').required().minLength(6)
    ];
  }

  @override
  Map<String, String> messages() {
    return {
      'email.email':'ایمیل شماره معتبر نیست',
      'email.required':'ایمیل الزامی می باشد',
      'password.required':'کلمه عبور الزامی می باشد',
      'password.min_length':'حداقل طول کلمه عبور باید ۶ کارکتر باشد'
    };
  }
}