import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/routes.dart';
import '../../data/guide_repository.dart';
import 'bookmarks_cubit.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<GuideRepository>();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: BlocBuilder<BookmarksCubit, Set<String>>(
        builder: (context, savedIds) {
          final saved =
              repository.getTopics().where((t) => savedIds.contains(t.id));
          if (saved.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Nothing saved yet.\nTap the bookmark icon on any guide to keep it here.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final topic in saved)
                Card(
                  child: ListTile(
                    title: Text(topic.title),
                    subtitle: Text(topic.category),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.pushNamed(
                      context,
                      Routes.detail,
                      arguments: topic,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
