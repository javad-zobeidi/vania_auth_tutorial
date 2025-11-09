import 'package:auth_vania/app/mail/verify_email.dart';
import 'package:auth_vania/app/mail/welcome_email.dart';
import 'package:auth_vania/database/mongodb/mongo_db_connection.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:vania/vania.dart';

class AuthRepository {
  final String _collection = 'users';
  DbCollection get collection => MongoDBConnection().collection(_collection);

  Future signIn(Map<String, dynamic> data) async {
    final user = await collection.findOne(where.eq('email', data['email']));

    if (user == null) {
      throw ArgumentError('کاربر پیدا نشد', "404");
    }

    if (!Hash().verify(data['password'], user['password'])) {
      throw ArgumentError('ایمیل یا نام کاربری صحیح نمی باشد.', "401");
    }

    if (user['is_verified'] == false) {
      throw ArgumentError('ابتدا ایمیل خود را تایید کنید.', "403");
    }
    
    return user;
  }

  Future signUp(Map<String, dynamic> data) async {
    data['password'] = Hash().make(data['password']);

    data['is_verified'] = false;

    final user = await collection.findOne(where.eq('email', data['email']));

    if (user != null) {
      // throw ArgumentError('این ایمیل از قبل موجود می باشد ', '400');
    }

    await collection.insert(data);

    await Cache.put(data['email'], '123456',
        duration: const Duration(minutes: 10));

    try {
      await VerifyEmail(to: data['email'], otp: '123456').send();
    } catch (e) {
      print(e);
    }

    return true;
  }

  Future verifyEmail(Map<String, dynamic> data) async {
    final user = await collection.findOne(where.eq('email', data['email']));

    if (user == null) {
      throw ArgumentError('کاربر پیدا نشد', "404");
    }

    final otp = await Cache.get(data['email']);

    if (otp == null) {
      throw ArgumentError('کد تایید صحیح نمی باشد', '400');
    }

    if (data['otp'] != int.parse(otp)) {
      throw ArgumentError('کد تایید صحیح نمی باشد', '400');
    }

    // await Cache.delete(data['email']);

    await collection.update(
        where.eq('email', data['email']), modify.set('is_verified', true));

    try {
      await WelcomeEmail(to: data['email']).send();
    } catch (e) {
      print(e);
    }

    return true;
  }
}
