import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:note_me/util/core/firebase_collections_constant.dart';

class NoteHomeProvider extends ChangeNotifier {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  Future<void> addNote(
    BuildContext context, {
    String? title,
    required String description,
  })  async{
    // Create a CollectionReference called users that references the firestore collection
    CollectionReference note = firestore.collection(
      FirebaseCollectionsConstant.note,
    );
    // Call the user's CollectionReference to add a new user
     note
        .add({
          'title': title, // John Doe
          'description': description,
          // include datetime
          "date": DateTime.now().toString(),
        })
        .then(
          (value) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Note Added"),
              backgroundColor: Colors.green,
            ),
          ),
        )
        .catchError(
          (error) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Failed to add note"),
              backgroundColor: Colors.red,
            ),
          ),
        );
  }
}
