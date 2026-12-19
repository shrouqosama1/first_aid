import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/routes.dart';
import '../../data/guide_repository.dart';
import '../../data/guide_topic.dart';
import 'search_cubit.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(context.read<GuideRepository>()),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Search')),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search guides, e.g. burn or bleeding',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: context.read<SearchCubit>().search,
                ),
              ),
              Expanded(
                child: BlocBuilder<SearchCubit, List<GuideTopic>>(
                  builder: (context, results) {
                    if (results.isEmpty) {
                      return const Center(child: Text('No results'));
                    }
                    return ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        for (final topic in results)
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
