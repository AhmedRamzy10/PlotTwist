import 'package:material_ui/material_ui.dart';

import '/models/movie.dart';

class MovieDetailsHeader extends StatelessWidget {
  final Movie movie;

  const MovieDetailsHeader({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        background: movie.backdropUrl != null
            ? Image.network(
                movie.backdropUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const ColoredBox(
                    color: Colors.black26,
                    child: Center(child: Icon(Icons.movie, size: 50)),
                  );
                },
              )
            : const ColoredBox(color: Colors.black26),
      ),
    );
  }
}
