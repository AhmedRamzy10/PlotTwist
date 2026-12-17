import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '/models/movie.dart';
import '/providers/rating_provider.dart';

class MovieRatingSection extends StatefulWidget {
  final Movie movie;

  const MovieRatingSection({super.key, required this.movie});

  @override
  State<MovieRatingSection> createState() => _MovieRatingSectionState();
}

class _MovieRatingSectionState extends State<MovieRatingSection> {
  @override
  void initState() {
    super.initState();

    context.read<RatingProvider>().loadRating(widget.movie.id);
  }

  @override
  Widget build(BuildContext context) {
    final ratingProvider = context.watch<RatingProvider>();
    final userRating = ratingProvider.getRating(widget.movie.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your Rating',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            ...List.generate(5, (index) {
              final starNumber = index + 1;

              IconData icon;

              if (userRating != null && userRating >= starNumber) {
                icon = Icons.star;
              } else if (userRating != null && userRating >= starNumber - 0.5) {
                icon = Icons.star_half;
              } else {
                icon = Icons.star_border;
              }

              return GestureDetector(
                onTapDown: (details) {
                  final isHalfStar = details.localPosition.dx < 20;

                  final newRating = isHalfStar
                      ? starNumber - 0.5
                      : starNumber.toDouble();

                  ratingProvider.rateMovie(widget.movie.id, newRating);
                },
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(icon, color: const Color(0xFFF5C518), size: 32),
                ),
              );
            }),

            const SizedBox(width: 8),

            if (userRating != null)
              Text(
                userRating.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),

        const SizedBox(height: 8),

        Text(
          userRating == null
              ? 'Tap a star to rate this movie.'
              : 'Your rating: ${userRating.toStringAsFixed(1)} / 5',
          style: const TextStyle(color: Colors.grey, fontSize: 14),
        ),

        if (userRating != null)
          TextButton(
            onPressed: () {
              ratingProvider.removeRating(widget.movie.id);
            },
            child: const Text('Remove my rating'),
          ),
      ],
    );
  }
}
