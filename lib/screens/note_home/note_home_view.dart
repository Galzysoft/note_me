import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_me/screens/note_details/note_details_view.dart';
import 'package:note_me/util/core/firebase_collections_constant.dart';
import 'package:provider/provider.dart';

import '../models/note_model.dart';
import 'note_home_provider.dart';

class NoteHomePage extends StatelessWidget {
  static const String route = '/NoteHomePage';
  static const String routeName = 'NoteHomePage';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => NoteHomeProvider(),
      builder: (context, child) => _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    final provider = context.read<NoteHomeProvider>();

    final Stream<QuerySnapshot<NoteModel>> _usersStream = FirebaseFirestore
        .instance
        .collection(FirebaseCollectionsConstant.note)
        .withConverter(
          fromFirestore: (snapshot, options) =>
              NoteModel.fromJson(snapshot.data() as Map<String, dynamic>),
          toFirestore: (note, options) => note.toJson(),
        )
        .orderBy('date', descending: true)
        .snapshots();

    return Scaffold(
      appBar: AppBar(title: Text("note Home"), backgroundColor: Colors.red),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          context.push(NoteDetailsPage.route);
        },
        child: Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot<NoteModel>>(
        stream: _usersStream,
        builder:
            (
              BuildContext context,
              AsyncSnapshot<QuerySnapshot<NoteModel>> snapshot,
            ) {
              if (snapshot.hasError) {
                return Text('Something went wrong');
              }

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text("Loading");
              }

              return ListView(
                children: snapshot.data!.docs.map((document) {
                  NoteModel data = document.data();

                  return ListTile(
                    title: Text(data.title ?? ""),
                    subtitle: Text(data.description ?? ""),
                    onTap: () {
                      print("document.id,document.id,  ${document.id}");
                      context.push(
                        NoteDetailsPage.route,
                        extra: NoteModel(
                          title: data.title,
                          description: data.description,
                          date: data.date,
                          id: document.id,
                        ),
                      );
                    },
                  );
                }).toList(),
              );
            },
      ),
    );
  }
}
