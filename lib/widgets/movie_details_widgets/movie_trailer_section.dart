import 'package:material_ui/material_ui.dart';

import '/models/movie_video.dart';

import 'package:url_launcher/url_launcher.dart';

class MovieTrailerSection extends StatelessWidget {
  final MovieVideo? trailer;

  const MovieTrailerSection({super.key, required this.trailer});

  Future<void> _openTrailer(BuildContext context) async {
    if (trailer == null || trailer!.key.isEmpty) return;

    final Uri youtubeUrl = Uri.parse(
      'https://www.youtube.com/watch?v=${trailer!.key}',
    );

    final bool launched = await launchUrl(
      youtubeUrl,
      mode: LaunchMode.externalApplication,
    );

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the trailer.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (trailer == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Official Trailer',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Card(
          child: ListTile(
            onTap: () => _openTrailer(context),
            leading: const Icon(
              Icons.play_circle_fill,
              color: Color(0xff00bfa6),
              size: 35,
            ),
            title: Text(trailer!.name),
            subtitle: const Text('Watch on YouTube'),
            trailing: const Icon(Icons.open_in_new),
          ),
        ),
      ],
    );
  }
}
