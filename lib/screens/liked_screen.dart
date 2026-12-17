import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/providers/movie_activity_provider.dart';
import '/widgets/movie_collection.dart';

class LikedScreen extends StatelessWidget {
  const LikedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activityProvider = context.watch<MovieActivityProvider>();

    return MovieCollectionScreen(
      title: 'Liked',
      movies: activityProvider.likedMovies,
      emptyMessage: 'You haven\'t liked any movies yet.',
      emptyIcon: Icons.favorite_outlined,
      onRemove: (movie) {
        activityProvider.toggleLiked(movie);
      },
    );
  }
}
