import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '/providers/movie_provider.dart';
import '/models/movie.dart';

import '/widgets/search_field.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final movieProvider = context.watch<MovieProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Movies')),

      body: Column(
        children: [
          SearchField(
            onChanged: (query) {
              setState(() {
                _searchQuery = query;
              });
            },
          ),

          Expanded(child: _buildSearchContent(movieProvider)),
        ],
      ),
    );
  }

  Widget _buildSearchContent(MovieProvider provider) {
    if (_searchQuery.trim().isEmpty) {
      return const Center(child: Text('Search for your favorite movies.'));
    }

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(provider.errorMessage!),
        ),
      );
    }

    if (provider.searchResults.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.movie_filter_outlined, size: 60, color: Colors.grey),

              SizedBox(height: 12),

              Text(
                'No Movies Found',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Text(
                'We couldn\'t find a movie with this name.\n'
                'Please check the spelling and try again.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.58,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: provider.searchResults.length,
      itemBuilder: (context, index) {
        final movie = provider.searchResults[index];

        return _buildMovieCard(context, movie);
      },
    );
  }

  Widget _buildMovieCard(BuildContext context, Movie movie) {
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

          const SizedBox(height: 6),

          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          Text(
            '★ ${movie.voteAverage.toStringAsFixed(1)}',
            style: const TextStyle(color: Colors.amber),
          ),
        ],
      ),
    );
  }
}
