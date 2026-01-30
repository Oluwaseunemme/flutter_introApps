import 'package:flutter/material.dart';
import 'AuthClass.dart';
import 'package:coffee_brew/CoffeeApp/common_stuffs/loading_spinner.dart';

class SignIn extends StatefulWidget {
  final VoidCallback setLogin;
  const SignIn({super.key,required this.setLogin});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool eyeOpen=true;
  String Email='',Password='';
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
              label: Text("Register",
                style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),))
        ],
        title: Text(
          "Login for coffee",
        style: TextStyle(
            color: Colors.black,
            fontSize: 23,
          fontWeight: FontWeight.bold
        ),),
        //centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height:50),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: TextFormField(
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
                    obscureText: !eyeOpen,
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
                        print("Email:$Email, Password:$Password");
                        if(Email.length>0) {
                          //print("Email:$Email, Password:$Password");
                          setState(() => loading=spinner);
                          dynamic result= await AuthUser().loginUser(email: Email, password: Password);
                          result==null? setState((){loading=Text(""); error="Login unsuccessful, check email/password!!";print("Error!!!");})
                              :null;
                        }
                        else {
                          print("Enter a valid email");
                        }
                      },
                      style: TextButton.styleFrom(backgroundColor: Colors.orangeAccent[400]),
                      child: Text(
                          "Sign in",
                        style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
                      )
                  ),
                ),
                SizedBox(height: 10,),
                Text(error,
                  style: TextStyle(color: Colors.red,fontSize: 14),
                ),
                SizedBox(height:50),
                loading
              ],
            )),
      )
    );
  }
}
