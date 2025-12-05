import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:note_me/screens/models/note_model.dart';

import '../../util/core/firebase_collections_constant.dart';

class NoteDetailsProvider extends ChangeNotifier {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  Future<void> addNote(
    BuildContext context, {
    String? title,
    required String description,
  }) async
  {
    // Create a CollectionReference called users that references the firestore collection
    CollectionReference note = firestore
        .collection(FirebaseCollectionsConstant.note)
        .withConverter<NoteModel>(
      fromFirestore: (snapshot, options) =>
          NoteModel.fromJson(snapshot.data() as Map<String, dynamic>),
      toFirestore: (note, options) => note.toJson(),
    );
    // Call the user's CollectionReference to add a new user
    note
        .add(NoteModel(title: title, description: description,date: DateTime.now().toString(),))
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

  Future<void> editNote(
      BuildContext context, {
        required  NoteModel model,
      }) async
  {
    // Create a CollectionReference called users that references the firestore collection
    CollectionReference<NoteModel> note = firestore
        .collection(FirebaseCollectionsConstant.note)
        .withConverter<NoteModel>(
      fromFirestore: (snapshot, options) =>
          NoteModel.fromJson(snapshot.data() as Map<String, dynamic>),
      toFirestore: (note, options) => note.toJson(),
    );
    // Call the user's CollectionReference to add a new user
    print("document.id, ${model.id.toString()}");
    note.doc(model.id)
        .update(model.toJson())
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
