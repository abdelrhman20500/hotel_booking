import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view_manger/Register_cubit/register_state.dart';

import '../../../domain/use_case/register_use_case.dart';


class RegisterCubit extends Cubit<RegisterState>{
  RegisterCubit(this.registerUseCase) : super(RegisterInitial());
  final RegisterUseCase registerUseCase;
  Future<void> register(String email, String password, String fullName,) async {
    emit(RegisterLoading());
    try {
      final result = await registerUseCase.call(
          fullName: fullName,
          email: email,
          password: password
      );
      emit(RegisterSuccess(authModel: result));
    } catch (e) {
      emit(RegisterFailure(error: e.toString()));
    }
  }
}