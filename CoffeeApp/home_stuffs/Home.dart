import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/AuthClass.dart';
import 'package:coffee_brew/CoffeeApp/Authentication_stuffs/fireStore.dart';
import 'package:coffee_brew/CoffeeApp/common_stuffs/loading_spinner.dart';
import 'package:coffee_brew/CoffeeApp/home_stuffs/data.dart';
import 'package:coffee_brew/CoffeeApp/home_stuffs/getSnapshot.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String myName='Anonymous',mySugar='';
  double myStrength=100,realData=100.0;
  Widget loading=Text('');
  @override
  Widget build(BuildContext context) {
    final User? user=Provider.of<User?>(context);
    return StreamProvider<List<Userinfo>>.value(
      initialData: const [],
      value: Datastore().coffs,
      child: Scaffold(
        backgroundColor: Colors.orange[100],
        appBar: AppBar(
          backgroundColor: Colors.orangeAccent[400],
          title: Text("Coffee Fans",style: TextStyle(color:Colors.black,fontWeight: FontWeight.bold),),
          //centerTitle: true,
          actions: [
            IconButton(
                onPressed: (){
                  showModalBottomSheet(
                    backgroundColor: Colors.orange[100],
                      context: context,
                      builder: (context)=>StatefulBuilder(
                        builder: (context,setModalState)=>Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                             Card(
                               color: Colors.orange[400],
                               child: Padding(
                                 padding: const EdgeInsets.fromLTRB(10,2,10,2),
                                 child: Text("Edit how you want your coffee",style:
                                 TextStyle(fontSize:23,color: Colors.black,fontWeight: FontWeight.bold),),
                               ),
                             ),
                             SizedBox(height: 20,),
                             SizedBox(
                               width: 250,
                               child: TextFormField(
                                 onChanged: (val){
                                   myName=val.isEmpty?'Anonymous':val;
                                 },
                                 decoration: InputDecoration(
                                   filled: true,
                                   fillColor: Colors.orange[200],
                                   border: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(15),
                                   ),
                                   labelText: "Enter your name",
                                 ),
                               ),
                             ),
                            SizedBox(height: 20,),
                            SizedBox(
                              width: 250,
                              child: DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.orange[200],
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    labelText: "Select Sugar",
                                  ),
                                  items:['1','2','3','4','5','6','7','8','9','10'].map((val){
                                    return DropdownMenuItem<String>(
                                      value: val,
                                      child: Text(val),
                                    );
                                  }).toList(),
                                  onChanged: (val){
                                    mySugar=val??'0';
                                  }),
                            ),
                            SizedBox(height: 20,),
                        Slider(
                          value: myStrength,
                          min: 100,
                          max: 1000,
                          activeColor: Colors.orangeAccent[400],
                          inactiveColor: Colors.white,
                          divisions: 9, // Optional: number of discrete divisions
                          label: myStrength.round().toString(), // Tooltip when sliding
                          onChanged: (double newValue) {
                            realData=newValue;
                            setModalState(() {
                              if(newValue==500){
                                return;
                              }
                              myStrength=newValue; // Update state with new value
                            });
                          }),
                            TextButton(
                                onPressed:() async{
                                  setModalState(() {
                                    loading=spinner;
                                  });
                                  String result= await Datastore(uid:user!.uid ).updateStore(sugar:mySugar, name: myName, strength: myStrength.toInt());
                                  result=='success'? (){loading=Text('');Navigator.pop(context);}():loading=Text("Failed to update details!!",style: TextStyle(color: Colors.red,fontSize: 18),);
                                  setModalState(() {});
                            },
                                style: TextButton.styleFrom(backgroundColor:Colors.orange[400] ),
                                child: Text("Update",style:TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 21))),
                            SizedBox(height: 10,),
                            loading,
                          ],
                        ),
                      ));
                },
                icon: Icon(Icons.settings,size: 25,)),
            TextButton.icon(
              label: Text("Sign out",style: TextStyle(color:Colors.black),),
              icon: Icon(Icons.person,size: 25,),
              onPressed: () async{
              String outResult=await AuthUser().signOut();
            },),
          ],
        ),
        body:userData(),

        ),
    );
  }
}
