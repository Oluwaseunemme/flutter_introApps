import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_brew/CoffeeApp/home_stuffs/data.dart';

class Datastore{
  final String? uid;
  Datastore({this.uid});
  final CollectionReference coffsCollection =FirebaseFirestore.instance.collection('coffs');

  Future<String> updateStore({required String sugar,required String name,required int strength}) async{
    try{
       await coffsCollection.doc(uid).set({
        'sugar':sugar,
        'name':name,
        'strength':strength
      });
       return 'success';
    }
    catch(e) {
      print(e.toString());
      return 'failure';
    }
  }

  Stream<List<Userinfo>> get coffs {
    return coffsCollection.snapshots().map((snapshot) {
      // Map each document to a Userinfo instance
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>; // Cast to Map
        return Userinfo(
          name: data['name'] ?? '',
          strength: data['strength'] ?? 0,
          sugar: data['sugar'] ?? '',
        );
      }).toList();
    });
  }
}