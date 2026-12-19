import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/routes.dart';
import '../../core/topic_icons.dart';
import '../../data/guide_repository.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  // Egypt emergency numbers.
  static const _numbers = [
    ('Police', '122', Icons.local_police),
    ('Fire department', '180', Icons.local_fire_department),
  ];

  // Guides to jump to quickly (ids from guide.json).
  static const _quickGuides = ['cpr', 'choking', 'bleeding'];

  Future<void> _call(BuildContext context, String number) async {
    final opened = await launchUrl(Uri(scheme: 'tel', path: number));
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open the dialer. Dial $number.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final topics = context.read<GuideRepository>().getTopics();

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(96),
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            onPressed: () => _call(context, '123'),
            icon: const Icon(Icons.call, size: 36),
            label: Text(
              'Call ambulance  123',
              style: text.titleLarge?.copyWith(
                color: colors.onError,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final (name, number, icon) in _numbers)
            Card(
              child: ListTile(
                leading: Icon(icon, color: colors.primary),
                title: Text(name),
                subtitle: Text(number),
                trailing: IconButton(
                  tooltip: 'Call $name',
                  icon: const Icon(Icons.call),
                  onPressed: () => _call(context, number),
                ),
                onTap: () => _call(context, number),
              ),
            ),
          const SizedBox(height: 24),
          Text('Life-saving guides', style: text.titleLarge),
          const SizedBox(height: 8),
          for (final id in _quickGuides)
            for (final topic in topics.where((t) => t.id == id))
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    child: Icon(
                      iconForTopic(topic.id),
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  title: Text(topic.title),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    Routes.detail,
                    arguments: topic,
                  ),
                ),
              ),
          const SizedBox(height: 16),
          Text(
            'Numbers are for Egypt. Stay calm, say where you are and what happened, and do not hang up until told to.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
