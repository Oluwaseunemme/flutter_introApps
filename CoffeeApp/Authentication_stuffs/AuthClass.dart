import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/fireStore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthUser{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<String?> signIn() async{
    try{
      UserCredential result=await _auth.signInAnonymously();
      User? user=result.user;
      return user!.uid;
    }
    catch(e){
      print(e.toString());
      return null;
    }
  }
  //below method check for changes

  Future<String> signOut()async {
    try {
      await _auth.signOut();
      return 'success';
    }
    catch (e) {
      print(e.toString());
      return 'failure';
    }
  }
  //method to sign anonymously

  //method to sign in with gmail and pass word
  Future<User?> loginUser({required String email, required String password})async{
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      User? user=result.user;
      return user;
    }
    catch(e){
      print(e.toString());
      return null;
    }
  }
  //method to register with email and password
  Future<User?> registerUser({required String email, required String password})async{
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      User? user=result.user;
      return user;
    }
    catch(e){
      print(e.toString());
      return null;
    }
 }
  Stream<User?> logState() {
    return _auth.authStateChanges();
  }

}