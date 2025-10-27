import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/project.dart';
import 'projects_page.dart' show projectsProvider;

class ProjectsBody extends ConsumerWidget {
  const ProjectsBody({
    super.key,
    this.compact = false,
    this.horizontalScroll = false,
  });

  final bool compact;          // tablet/mobil üçün sıx layout
  final bool horizontalScroll; // mobil üçün yatay scroll

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(projectsProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Xəta: $e')),
      data: (items) {
        if (items.isEmpty) {
          return const Center(child: Text('Hələ layihə yoxdur'));
        }

        // MOBİL: yatay sürüşən kartlar
        if (compact && horizontalScroll) {
          return SizedBox(
            height: 230,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => SizedBox(
                width: 220,
                child: ProjectTile(p: items[i], compact: true),
              ),
            ),
          );
        }

        // TABLET/DESKTOP: adaptiv grid
        final embedded = compact && !horizontalScroll; // parent scroll idarə edir
        final grid = GridView.builder(
          padding: const EdgeInsets.all(16),
          shrinkWrap: embedded,
          physics: embedded ? const NeverScrollableScrollPhysics() : null,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 300,   // dar paneldə 1 sütun, genişləyəndə 2+
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.78,    // bir az hündür kart
          ),
          itemCount: items.length,
          itemBuilder: (_, i) => ProjectTile(p: items[i], compact: compact),
        );

        final title = Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text(
            'Projects',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        );

        if (embedded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              const SizedBox(height: 8),
              grid,
            ],
          );
        } else {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              const SizedBox(height: 8),
              Expanded(child: grid),
            ],
          );
        }
      },
    );
  }
}

class ProjectTile extends StatelessWidget {
  const ProjectTile({super.key, required this.p, this.compact = false});
  final Project p;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hasImage = (p.thumbnailUrl ?? '').isNotEmpty;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {},
        hoverColor: cs.primary.withOpacity(.06),
        splashColor: cs.primary.withOpacity(.10),
        highlightColor: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Şəkil: bir qədər “yastı” — mətndə yer qalır
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 2.0, // 16/9 əvəzinə
                child: hasImage
                    ? CachedNetworkImage(
                        imageUrl: p.thumbnailUrl!,
                        fit: BoxFit.cover,
                        placeholder: (_, __) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (_, __, ___) =>
                            const Icon(Icons.broken_image),
                      )
                    : Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              cs.secondaryContainer,
                              cs.secondaryContainer.withOpacity(.85),
                            ],
                          ),
                        ),
                        child: Icon(Icons.apps, size: 40,
                            color: cs.onSecondaryContainer.withOpacity(.8)),
                      ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(compact ? 8 : 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Başlıq — brend rəngi
                  Text(
                    p.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Təsvir — sakit ton
                  Text(
                    p.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
