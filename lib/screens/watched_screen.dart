import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/providers/movie_activity_provider.dart';
import '/widgets/movie_collection.dart';

class WatchedScreen extends StatelessWidget {
  const WatchedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activityProvider = context.watch<MovieActivityProvider>();

    return MovieCollectionScreen(
      title: 'Watched',
      movies: activityProvider.watchedMovies,
      emptyMessage: 'You haven\'t watched any movies yet.',
      emptyIcon: Icons.visibility_outlined,
      onRemove: (movie) {
        activityProvider.toggleWatched(movie);
      },
    );
  }
}
