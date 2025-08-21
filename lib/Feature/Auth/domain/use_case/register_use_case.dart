import '../../data/model/auth_model.dart';
import '../repo/auth_repo.dart';

class RegisterUseCase{
  final AuthRepo authRepo;
  RegisterUseCase(this.authRepo);
  Future<AuthModel> call({required String fullName, required String email,required String password}) async {
    return await authRepo.userRegister(fullName: fullName, email: email, password: password);
  }
}