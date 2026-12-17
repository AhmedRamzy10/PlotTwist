import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/models/movie.dart';
import '/providers/movie_activity_provider.dart';

class MovieActivityButtons extends StatelessWidget {
  final Movie movie;
  const MovieActivityButtons({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final activityProvider = context.watch<MovieActivityProvider>();

    final isWatched = activityProvider.isWatched(movie.id);
    final isLiked = activityProvider.isLiked(movie.id);

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              activityProvider.toggleWatched(movie);
            },
            icon: Icon(
              isWatched ? Icons.visibility : Icons.visibility_outlined,
            ),
            label: Text(isWatched ? 'Watched' : 'Mark as watched'),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              activityProvider.toggleLiked(movie);
            },
            icon: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              color: isLiked ? Colors.red : null,
            ),
            label: Text(isLiked ? 'Liked' : 'Like'),
          ),
        ),
      ],
    );
  }
}
