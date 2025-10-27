import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/blog.dart';
import '../data/blogs_api.dart';

/// Blogs siyahısı üçün provider (sənin əvvəlki ilə eyni)
final blogsProvider =
    FutureProvider<List<Blog>>((ref) => ref.read(blogsApiProvider).fetchAll());

/// Yeni: compact və embeddedList parametrləri əlavə olundu
class BlogsBody extends ConsumerWidget {
  const BlogsBody({
    super.key,
    this.compact = false,
    this.embeddedList = false,
  });

  /// Mobil/Tablet üçün daha sıx layout (kiçik padding, daha az sətir)
  final bool compact;

  /// Parent scroll idarə edirsə (məs: SingleChildScrollView/CustomScrollView),
  /// iç ListView-ın skrolunu söndür (nested scroll problemi olmasın)
  final bool embeddedList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(blogsProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Error: Failed to fetch data'),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const Center(child: Text('No blog posts yet'));
        }

        return ListView.separated(
          padding: EdgeInsets.all(compact ? 12 : 16),
          shrinkWrap: embeddedList, // parent scroll idarə edir
          physics: embeddedList ? const NeverScrollableScrollPhysics() : null,
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) => _BlogCard(b: items[i], compact: compact),
        );
      },
    );
  }
}

class _BlogCard extends StatelessWidget {
  const _BlogCard({required this.b, this.compact = false});

  final Blog b;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hasImage = (b.imageUrl ?? '').isNotEmpty;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasImage)
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: CachedNetworkImage(
                  imageUrl: b.imageUrl!,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.all(compact ? 10 : 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  b.title,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                if ((b.author ?? '').isNotEmpty)
                  Text('by ${b.author}',
                      style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 8),
                Text(
                  b.content,
                  maxLines: compact ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                ),
                if (b.createdAt != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    b.createdAt!.toLocal().toString(),
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
