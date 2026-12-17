import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '/models/movie.dart';

class WatchlistMovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onRemove;

  const WatchlistMovieCard({super.key, required this.movie, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/movie/${movie.id}', extra: movie);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: movie.posterUrl != null
                  ? Image.network(
                      movie.posterUrl!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const ColoredBox(
                          color: Colors.black26,
                          child: Center(child: Icon(Icons.movie)),
                        );
                      },
                    )
                  : const ColoredBox(
                      color: Colors.black26,
                      child: Center(child: Icon(Icons.movie)),
                    ),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          Row(
            children: [
              Expanded(
                child: Text(
                  '★ ${movie.voteAverage.toStringAsFixed(1)}',
                  style: const TextStyle(color: Color(0xFFF5C518)),
                ),
              ),

              if (onRemove != null)
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: 'Remove movie',
                ),
            ],
          ),
        ],
      ),
    );
  }
}
