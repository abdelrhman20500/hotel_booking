import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/use_case/login_use_case.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState>{
  LoginCubit(this.loginUseCase) : super(LoginInitial());
  final LoginUseCase loginUseCase;
  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final result = await loginUseCase.call(
        email: email,
        password: password,
      );
      emit(LoginSuccess(authModel: result));
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }
}