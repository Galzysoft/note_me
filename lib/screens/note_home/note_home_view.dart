import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_me/screens/note_details/note_details_view.dart';
import 'package:provider/provider.dart';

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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.white, Colors.black, Colors.blue],
          ).createShader(bounds),
          child: Text("Note Me", style: TextStyle(color: Colors.white)),
        ),
      ),
      backgroundColor: Colors.redAccent,
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          provider.addNote(context, description: "buseeee",title: "aboki  metula");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
