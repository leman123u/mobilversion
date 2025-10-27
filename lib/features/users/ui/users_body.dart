// lib/features/users/ui/users_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/users_api.dart';
import '../data/user.dart';

final usersProvider =
    FutureProvider<List<User>>((ref) => ref.read(usersApiProvider).fetchAll());

class UsersBody extends ConsumerWidget {
  const UsersBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(usersProvider);
    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Xəta: $e')),
      data: (items) => ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final u = items[i];
          return ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            tileColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(.3),
            title: Text(u.name, style: Theme.of(context).textTheme.titleMedium),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (u.profession != null) Text('Profession: ${u.profession}'),
                if (u.experience != null) Text('Experience: ${u.experience}'),
                if (u.socialLinks != null) Text('Links: ${u.socialLinks}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
