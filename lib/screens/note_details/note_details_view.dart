import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_me/screens/models/note_model.dart';
import 'package:provider/provider.dart';

import 'note_details_provider.dart';

class NoteDetailsPage extends StatefulWidget {
  static const String route = '/NoteDetailsPage';
  static const String routeName = 'NoteDetailsPage';
final NoteModel ?data;

   NoteDetailsPage({super.key, this.data});

  @override
  State<NoteDetailsPage> createState() => _NoteDetailsPageState();
}

class _NoteDetailsPageState extends State<NoteDetailsPage> {
  TextEditingController titleController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(widget.data is NoteModel){
      titleController.text=widget.data!.title??"";
      descriptionController.text=widget.data!.description??"";

    }
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => NoteDetailsProvider(),
      builder: (context, child) => _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    final provider = context.read<NoteDetailsProvider>();

    return PopScope(canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          if ((titleController.text.isEmpty&& descriptionController.text.isEmpty)){

            context.pop(true);
          }
          else if(widget.data is NoteModel){
            provider.editNote(context,model: NoteModel( description: descriptionController.text,
                title: titleController.text,id: widget.data!.id.toString())).then((value) =>context.pop(true),);
          }
          else {
            provider.addNote(context, description: descriptionController.text,
                title: titleController.text).then(( value) =>context.pop(true),);
          }


        }
      },

      child: Scaffold(
        appBar: AppBar(title: Text("note Details")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextField(controller: titleController,
                  decoration: InputDecoration(
                    hintText: "title",
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                  ),
                ),
                Expanded(
                  child: TextField(controller: descriptionController,
                    decoration: InputDecoration(
                      hintText: "description", border: InputBorder.none,
                      enabledBorder: InputBorder.none,),
                    maxLines: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
