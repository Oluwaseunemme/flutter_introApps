import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/AuthClass.dart';
import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/Authentication.dart';
import 'package:coffee_brew/CoffeeApp/home_stuffs/Home.dart';
import 'package:coffee_brew/CoffeeApp/wrapper_stuffs/Wrapper.dart';
import 'package:flutter/material.dart';
import 'package:coffee_brew/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  return runApp(
      StreamProvider<User?>.value(
        initialData: null,
        value: AuthUser().logState(),
        child: MaterialApp(
          home:Wrapper()
        ),
  ));
}