import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/widgets/watchlist_movie_card.dart';

import '/providers/watchlist_provider.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final watchlistProvider = context.watch<WatchlistProvider>();

    final movies = watchlistProvider.watchlist;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Watchlist'),
        actions: [
          if (movies.isNotEmpty)
            IconButton(
              onPressed: () {
                _showClearConfirmation(context);
              },
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Clear watchlist',
            ),
        ],
      ),

      body: movies.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bookmark_border, size: 70, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Your watchlist is empty.',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Save movies you want to watch later.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.58,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
              ),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];

                return WatchlistMovieCard(
                  movie: movie,
                  onRemove: () {
                    context.read<WatchlistProvider>().removeMovie(movie.id);
                  },
                );
              },
            ),
    );
  }

  void _showClearConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Clear Watchlist?'),
          content: const Text(
            'Are you sure you want to remove all saved movies?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<WatchlistProvider>().clearWatchlist();
                Navigator.pop(dialogContext);
              },
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );
  }
}
