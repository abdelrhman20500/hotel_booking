import 'package:hotel_booking/Core/function/api_service.dart';
import 'package:hotel_booking/Feature/Auth/data/model/auth_model.dart';
import 'package:hotel_booking/Feature/Auth/domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo{
  final ApiService apiService;

  AuthRepoImpl({required this.apiService});
  @override
  Future<AuthModel> userLogin({required String email, required String password})async{
    var response = await apiService.post("account/login",{
      "email": email,
      "password": password
    });
    if(response.statusCode ==200){
      final authModel = AuthModel.fromJson(response.data);
      print(authModel.token);
      print(authModel.email);
      print(authModel.displayName);
      return authModel;
    }else{
      throw Exception('Failed to login'); // Handle error appropriately
    }
  }

  @override
  Future<AuthModel> userRegister({required String fullName, required String email, required String password})async{
    var response = await apiService.post("account/register",{
      "displayName": fullName,
      "email": email,
      "password": password
    });
    if(response.statusCode ==200){
      final authModel = AuthModel.fromJson(response.data);
      print(authModel.token);
      print(authModel.email);
      print(authModel.displayName);
      return authModel;
    }else{
      throw Exception('Failed to login'); // Handle error appropriately
    }
  }
  
}