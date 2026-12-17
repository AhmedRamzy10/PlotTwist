import 'package:material_ui/material_ui.dart';

import '/models/movie.dart';
import 'watchlist_movie_card.dart';

import 'package:go_router/go_router.dart';

class MovieCollectionScreen extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final String emptyMessage;
  final IconData emptyIcon;
  final Function(Movie movieId) onRemove;

  const MovieCollectionScreen({
    super.key,
    required this.title,
    required this.movies,
    required this.emptyMessage,
    required this.emptyIcon,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text(title),
      ),

      body: movies.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(emptyIcon, size: 70, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(emptyMessage, style: const TextStyle(fontSize: 18)),
                ],
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = (constraints.maxWidth / 180).floor().clamp(
                  2,
                  5,
                );

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.58,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];

                    return WatchlistMovieCard(
                      movie: movie,
                      onRemove: () => onRemove(movie),
                    );
                  },
                );
              },
            ),
    );
  }
}
