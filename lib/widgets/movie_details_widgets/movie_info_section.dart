import 'package:material_ui/material_ui.dart';

import '/models/movie.dart';

class MovieInfoSection extends StatelessWidget {
  final Movie movie;

  const MovieInfoSection({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (movie.posterUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              movie.posterUrl!,
              width: 110,
              height: 165,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  width: 110,
                  height: 165,
                  child: ColoredBox(
                    color: Colors.black26,
                    child: Icon(Icons.movie),
                  ),
                );
              },
            ),
          ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                movie.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              const SizedBox(height: 12),

              Text(
                '★ ${movie.voteAverage.toStringAsFixed(1)} / 10',
                style: const TextStyle(color: Color(0xFFF5C518), fontSize: 18),
              ),

              const SizedBox(height: 8),

              Text('Release date: ${movie.releaseDate ?? 'Unknown'}'),
            ],
          ),
        ),
      ],
    );
  }
}
