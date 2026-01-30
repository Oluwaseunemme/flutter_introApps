import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/signIn.dart';
import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/signUp.dart';
import 'package:flutter/material.dart';

bool logIn=true;
class Auth extends StatefulWidget {// Accepting logIn as a parameter
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  void setLogin()=>setState(() {
    logIn=!logIn;
    print("Called");
  });

  @override
  Widget build(BuildContext context) {
    return logIn? SignIn(setLogin:()=>{setLogin()}):SignUp(setLogin:()=>{setLogin()});
  }
}
