import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking/Core/function/api_service.dart';
import 'package:hotel_booking/Feature/Auth/data/repo/repo_impl.dart';
import 'package:hotel_booking/Feature/Auth/domain/use_case/login_use_case.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view/register_screen.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view_manger/Login_cubit/login_cubit.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view_manger/Login_cubit/login_state.dart';
import '../../../../Core/utils/error_dialog.dart';
import '../../../../Core/utils/loading_dialog.dart';
import '../../../../Core/utils/success_dialog.dart';
import '../../../../Core/widgets/custom_text_button.dart';
import '../../../../Core/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});

  static const String routeName= "LoginScreen";

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (context) => LoginCubit(LoginUseCase(AuthRepoImpl(apiService: ApiService(Dio(),),),),),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            showLoadingDialog(context);
          } else if (state is LoginFailure) {
            showErrorDialog(context, "try again Later!");
          } else if (state is LoginSuccess) {
            showSuccessDialog(context,"Login Successfully");
            // Navigate to another screen or perform any action on success
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_back, color: Colors.black,)),
            ),
            body: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Let’s Sign you in", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                          Text("Lorem ipsum dolor sit amet, consectetur", style: TextStyle(fontSize: 16),),
                        ],
                      ),
                      SizedBox(height: height * 0.07),

                      const Text(
                        "Email Address",
                        style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: height * 0.02),
                      CustomTextField(
                        hintText: "Enter Your Email Address",
                        controller: emailController,
                      ),
                      SizedBox(height: height * 0.04),
                      const Text(
                        "Password",
                        style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: height * 0.02),
                      CustomTextField(
                        hintText: "Enter Your Password",
                        controller: passwordController,
                        suffixIcon: const Icon(Icons.remove_red_eye_outlined, size: 32),
                      ),
                      SizedBox(height: height * 0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {},
                            child: const Text(
                              "Forget password",
                              style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.08),
                      Container(
                        height: height * 0.07,
                        decoration: BoxDecoration(
                          color: const Color(0xff2853AF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: CustomTextButton(
                            text: "SignIn",
                            onTab: () {
                              if (formKey.currentState!.validate()) {
                                BlocProvider.of<LoginCubit>(context).login(
                                  emailController.text,
                                  passwordController.text,
                                );
                              }
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Don’t have an account?',
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                          SizedBox(width: width * 0.01),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, RegisterScreen.routeName);
                            },
                            child: const Text(
                              'Create Account',
                              style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
