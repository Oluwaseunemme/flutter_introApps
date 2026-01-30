import 'package:coffee_brew/CoffeeApp/home_stuffs/data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';

class userData extends StatefulWidget {
  const userData({super.key});

  @override
  State<userData> createState() => _userDataState();
}

class _userDataState extends State<userData> {

  @override
  Widget build(BuildContext context) {
    final coffs= Provider.of<List<Userinfo>>(context);
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage("lib/img/img_2.png"),fit: BoxFit.fitHeight)
      ),
      child: ListView.builder(
         itemCount: coffs.length,
          itemBuilder: (context,index)=>Padding(
            padding: const EdgeInsets.fromLTRB(10,1,10,1),
            child: Card(
              color: Colors.orange[300],
              child: ListTile(
                title: Text(coffs[index].name,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                subtitle: Text("This user takes ${coffs[index].sugar} cubes of sugar",style: TextStyle(color: Colors.black,fontSize: 18),),
                leading: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.brown[coffs[index].strength],
              )),
            ),
          )),
    );
  }
}
