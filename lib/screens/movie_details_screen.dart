import 'package:material_ui/material_ui.dart';

import '/providers/movie_provider.dart';

import 'package:provider/provider.dart';

import '/models/movie.dart';
import '/providers/watchlist_provider.dart';
import '/providers/movie_details_provider.dart';

import '/widgets/movie_details_widgets/movie_detail_header.dart';
import '/widgets/movie_details_widgets/movie_info_section.dart';
import '/widgets/movie_details_widgets/movie_cast_section.dart';
import '/widgets/movie_details_widgets/movie_trailer_section.dart';
import '/widgets/movie_details_widgets/movie_activity_buttons.dart';
import '/widgets/movie_details_widgets/movie_rating.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  @override
  void initState() {
    super.initState();

    final language = context.read<MovieProvider>().language;
    context.read<MovieDetailsProvider>().fetchMovieDetails(
      widget.movie.id,
      language: language,
    );
  }

  @override
  Widget build(BuildContext context) {
    final detailsProvider = context.watch<MovieDetailsProvider>();
    final watchlistProvider = context.watch<WatchlistProvider>();

    final movie = detailsProvider.movie?.id == widget.movie.id
        ? detailsProvider.movie!
        : widget.movie;

    final isInWatchlist = watchlistProvider.isInWatchlist(movie.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          MovieDetailsHeader(movie: movie),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MovieInfoSection(movie: movie),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        await context.read<WatchlistProvider>().toggleMovie(
                          movie,
                        );
                      },
                      icon: Icon(
                        isInWatchlist ? Icons.bookmark : Icons.bookmark_border,
                      ),
                      label: Text(
                        isInWatchlist
                            ? 'Remove from Watchlist'
                            : 'Add to Watchlist',
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  MovieActivityButtons(movie: movie),

                  const SizedBox(height: 24),

                  MovieRatingSection(movie: movie),

                  const SizedBox(height: 28),

                  if (detailsProvider.isLoading)
                    const Center(child: CircularProgressIndicator()),

                  if (detailsProvider.errorMessage != null) ...[
                    Text(
                      detailsProvider.errorMessage!,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                    TextButton(
                      onPressed: () {
                        context.read<MovieDetailsProvider>().fetchMovieDetails(
                          widget.movie.id,
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],

                  const Text(
                    'Overview',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    movie.overview.isEmpty
                        ? 'No overview available.'
                        : movie.overview,
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 28),

                  if (!detailsProvider.isLoading)
                    MovieCastSection(cast: detailsProvider.cast),

                  const SizedBox(height: 28),

                  if (!detailsProvider.isLoading)
                    MovieTrailerSection(trailer: detailsProvider.trailer),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
