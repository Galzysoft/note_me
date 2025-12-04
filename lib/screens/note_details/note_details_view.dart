import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'note_details_provider.dart';

class NoteDetailsPage extends StatelessWidget {
  static const String route = '/NoteDetailsPage';
  static const String routeName = 'NoteDetailsPage';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => NoteDetailsProvider(),
      builder: (context, child) => _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    final provider = context.read<NoteDetailsProvider>();

    return Container();
  }
}

