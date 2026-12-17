import 'package:material_ui/material_ui.dart';

import '/models/cast_member.dart';

class MovieCastSection extends StatelessWidget {
  final List<CastMember> cast;

  const MovieCastSection({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    if (cast.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Cast',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 190,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cast.length,
            itemBuilder: (context, index) {
              final actor = cast[index];

              return SizedBox(
                width: 110,
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: actor.profileUrl != null
                            ? Image.network(
                                actor.profileUrl!,
                                width: 100,
                                height: 120,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const SizedBox(
                                    width: 100,
                                    height: 120,
                                    child: ColoredBox(
                                      color: Colors.black26,
                                      child: Icon(Icons.person),
                                    ),
                                  );
                                },
                              )
                            : const SizedBox(
                                width: 100,
                                height: 120,
                                child: ColoredBox(
                                  color: Colors.black26,
                                  child: Icon(Icons.person),
                                ),
                              ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        actor.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      Text(
                        actor.character,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
