import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_booking/Core/function/api_service.dart';
import 'package:hotel_booking/Feature/Auth/data/repo/repo_impl.dart';
import 'package:hotel_booking/Feature/Auth/domain/use_case/register_use_case.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view/login_screen.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view_manger/Register_cubit/register_cubit.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view_manger/Register_cubit/register_state.dart';

import '../../../../Core/utils/error_dialog.dart';
import '../../../../Core/utils/loading_dialog.dart';
import '../../../../Core/utils/success_dialog.dart';
import '../../../../Core/widgets/custom_text_button.dart';
import '../../../../Core/widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
   RegisterScreen({super.key});

   static const String routeName ="RegisterScreen";
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
   GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (context) => RegisterCubit(RegisterUseCase(AuthRepoImpl(apiService: ApiService(Dio(),),),),),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterLoading) {
            showLoadingDialog(context);
          } else if (state is RegisterFailure) {
            showErrorDialog(context, "try again Later!");
          } else if (state is RegisterSuccess) {
            showSuccessDialog(context,"Register Successfully");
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
                          Text("Create Account", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                          Text("Lorem ipsum dolor sit amet, consectetur", style: TextStyle(fontSize: 16),),
                        ],
                      ),
                      SizedBox(height: height * 0.07),
                      const Text(
                        "Full Name",
                        style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: height * 0.02),
                      CustomTextField(
                        hintText: "Enter Your Full Name",
                        controller: nameController,
                      ),
                      SizedBox(height: height * 0.04),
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
                      SizedBox(height: height * 0.08),
                      Container(
                        height: height * 0.07,
                        decoration: BoxDecoration(
                          color: const Color(0xff2853AF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: CustomTextButton(
                            text: "Create An Account",
                            onTab: () {
                              if (formKey.currentState!.validate()) {
                                BlocProvider.of<RegisterCubit>(context).register(
                                    emailController.text,
                                    passwordController.text,
                                    nameController.text,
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
                            'Already have an account?',
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                          SizedBox(width: width * 0.01),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, LoginScreen.routeName);
                            },
                            child: const Text(
                              'SignIn',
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
