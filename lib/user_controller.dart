import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  Stream<QuerySnapshot> StreamUsers() {
    return users.snapshots();
  }

  Future<void> createUsers(String nama, String desc) {
    return users.add({'nama': nama, 'desc': desc});
  }
}
