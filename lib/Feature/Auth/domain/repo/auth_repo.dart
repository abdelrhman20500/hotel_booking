import '../../data/model/auth_model.dart';

abstract class AuthRepo{
  Future<AuthModel> userLogin({required String email, required String password});
  Future<AuthModel> userRegister({required String fullName, required String email, required String password});

}