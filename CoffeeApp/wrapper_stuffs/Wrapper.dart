import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/Authentication.dart';
import 'package:coffee_brew/CoffeeApp/home_stuffs/Home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user=Provider.of<User?>(context);
    return user!=null? Home():Auth();
    //return Auth();
  }
}

