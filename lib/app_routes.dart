import 'package:go_router/go_router.dart';
import 'package:note_me/screens/models/note_model.dart';
import 'package:note_me/screens/note_details/note_details_view.dart';
import 'package:note_me/screens/note_home/note_home_view.dart';

class AppRoutes {
  static GoRouter router = GoRouter(
    initialLocation: NoteHomePage.route,
    routes: [
      GoRoute(
        path: NoteHomePage.route,
        name: NoteHomePage.routeName,
        builder: (context, state) => NoteHomePage(),
      ),
      GoRoute(
        path: NoteDetailsPage.route,
        name: NoteDetailsPage.routeName,
        builder: (context, state) => NoteDetailsPage(
          data: state.extra is NoteModel ? state.extra as NoteModel : null,
        ),
      ),
    ],
  );
}
