import 'package:flutter/material.dart';
import 'AuthClass.dart';
import 'package:coffee_brew/CoffeeApp/common_stuffs/loading_spinner.dart';

class SignUp extends StatefulWidget {
  final VoidCallback setLogin;
  const SignUp({super.key,required this.setLogin});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _formKey=GlobalKey<FormState>();
  bool eyeOpen=true;
  String Email='',Password='',confirmPassword='';
  String error='';
  Widget loading=Text("");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.orange[100],
        appBar: AppBar(
          backgroundColor: Colors.orangeAccent[400],
          actions: [
            TextButton.icon(
                onPressed: (){
                   widget.setLogin();
                },
                icon: Icon(Icons.person),
                label: Text("Login",
                  style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),))
          ],
          title: Text(
            "Register for coffee",
            style: TextStyle(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.bold
            ),),
          //centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height:50),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                    child: TextFormField(
                      validator: (val)=>val!.isNotEmpty? null:"Enter an Email address!!",
                      onChanged: (val){
                        setState(() {
                          error='';
                          Email=val;
                        });
                      },
                      decoration: InputDecoration(
                        fillColor: Colors.orange[50],
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: "E-mail Address",
                        //suffix: IconButton(onPressed: onPressed, icon: icon)
                      ),
                    ),
                  ),
                  SizedBox(height:40),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15,0,15,0),
                    child: TextFormField(
                      obscureText: true,
                        validator: (val)=>val!.length>6? null:"Password must be greater than 6",
                      onChanged: (val){
                        setState(() {
                          error='';
                          Password=val;
                        });
                      },
                      decoration: InputDecoration(
                        fillColor: Colors.orange[50],
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: "Password",
              
                      ),
                    ),
                  ),
                  SizedBox(height:40),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15,0,15,0),
                    child: TextFormField(
                      obscureText: !eyeOpen,
                        validator: (val)=>val==confirmPassword? null:"Password do not match!!!!",
                      onChanged: (val){
                        setState(() {
                          confirmPassword=val;
                        });
                      },
                      decoration: InputDecoration(
                        fillColor: Colors.orange[50],
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        labelText: "Confirm Password",
                        suffix: IconButton(
                            onPressed: (){
                              setState(() {
                                eyeOpen= eyeOpen? false:true;
                              });
                            },
                            icon: eyeOpen? Icon(Icons.visibility,size: 20,):Icon(Icons.visibility_off)),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                      ),
                    ),
                  ),
                  SizedBox(height:30),
                  SizedBox(
                    width: 150,
                    child: TextButton(
                        onPressed: ()async{
                          if(Password==confirmPassword && _formKey.currentState!.validate()) {
                            print("Email:$Email, Password:$Password");
                            setState(() => loading=spinner);
                            dynamic result= await AuthUser().registerUser(email: Email, password: Password);
                            //remove fading circle spin as soon as we receive data
                            result==null? setState((){loading=Text(""); error="Registration unsuccessful, check email address!!";print("Error!!!");})
                                :(){print("Registration successful");AuthUser().signOut();widget.setLogin();}();
                          }
                          else {
                            print("Password do not match");
                          }
                        },
                        style: TextButton.styleFrom(backgroundColor: Colors.orangeAccent[400]),
                        child: Text(
                          "Sign up",
                          style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
                        )
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text(error,
                  style: TextStyle(color: Colors.red,fontSize: 14),
                  ),
                  SizedBox(height:30),
                  loading
                ],
              )),
        )
    );
  }
}