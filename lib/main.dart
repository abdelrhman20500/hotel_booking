import 'package:flutter/material.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view/login_screen.dart';
import 'package:hotel_booking/Feature/Auth/presentation/view/register_screen.dart';

void main(){
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routeName:(_)=>LoginScreen(),
        RegisterScreen.routeName:(_)=>RegisterScreen(),
      },
      initialRoute: RegisterScreen.routeName,
    );
  }
}

