
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/routes.dart';
import '../../core/topic_icons.dart';
import '../../data/guide_repository.dart';
import '../../data/guide_topic.dart';
import 'guide_cubit.dart';
import 'quick_access_screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onNavigateToTab,
  });

  final ValueChanged<int>? onNavigateToTab;

  static const navy = Color(0xFF061525);
  static const blue = Color(0xFF102D46);
  static const teal = Color(0xFF28E0E0);
  static const purple = Color(0xFF9D8CFF);
  static const red = Color(0xFFEF354B);

  static const images = {
    'cpr': 'assets/images/cpr.jpg',
    'bleeding': 'assets/images/bleeding.jpg',
    'burns': 'assets/images/burns.jpg',
    'choking': 'assets/images/choking.jpg',
    'fractures': 'assets/images/fractures.jpg',
    'fracture': 'assets/images/fractures.jpg',
    'poisoning': 'assets/images/poisoning.jpg',
    'poison': 'assets/images/poisoning.jpg',
    'car_crash': 'assets/images/first_aid_kit.jpg',
  };

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GuideCubit(
        context.read<GuideRepository>(),
      ),
      child: Scaffold(
        backgroundColor: navy,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF102D48),
                navy,
                Color(0xFF09152B),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: BlocBuilder<GuideCubit, List<GuideTopic>>(
              builder: (context, topics) {
                if (topics.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: teal,
                    ),
                  );
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;

                    final columns = width > 1050
                        ? 3
                        : width > 650
                            ? 2
                            : 1;

                    return ListView(
                      padding: EdgeInsets.symmetric(
                        horizontal: width > 900 ? 28 : 18,
                        vertical: 20,
                      ),
                      children: [
                        _header(context, topics),

                        const SizedBox(height: 28),

                        _emergencyBanner(context),

                        const SizedBox(height: 30),

                        _sectionTitle(
                          'First Aid Categories',
                          'Medical guides',
                        ),

                        const SizedBox(height: 17),

                        GridView.builder(
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          itemCount: topics.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 18,
                            mainAxisSpacing: 18,
                            mainAxisExtent: 155,
                          ),
                          itemBuilder: (context, index) {
                            return _topicCard(
                              context,
                              topics[index],
                            );
                          },
                        ),

                        const SizedBox(height: 32),

                        _sectionTitle(
                          'Quick Access',
                          'Explore more',
                        ),

                        const SizedBox(height: 17),

                        GridView.count(
                          crossAxisCount: width > 1000 ? 4 : 2,
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 2.4,
                          children: [
                            _quickCard(
                              Icons.medical_services_outlined,
                              'First Aid Kit',
                              red,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const FirstAidKitScreen(),
                                  ),
                                );
                              },
                            ),

                            _quickCard(
                              Icons.menu_book_rounded,
                              'Saved Guides',
                              teal,
                              onTap: () {
                                onNavigateToTab?.call(2);
                              },
                            ),

                            _quickCard(
                              Icons.notifications_active_outlined,
                              'Emergency Tips',
                              purple,
                              onTap: () {
                                onNavigateToTab?.call(3);
                              },
                            ),

                            _quickCard(
                              Icons.verified_user_outlined,
                              'Safety Tips',
                              teal,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SafetyTipsScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // HEADER

  Widget _header(
    BuildContext context,
    List<GuideTopic> topics,
  ) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [
                teal,
                Color(0xFF147FA7),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: teal.withValues(alpha: 0.3),
                blurRadius: 18,
              ),
            ],
          ),
          child: const Icon(
            Icons.health_and_safety,
            color: Colors.white,
            size: 34,
          ),
        ),

        const SizedBox(width: 14),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'First Aid '),
                    TextSpan(
                      text: 'Guide',
                      style: TextStyle(color: teal),
                    ),
                  ],
                ),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Be ready. Save lives.',
                style: TextStyle(
                  color: Color(0xFFB4C8DA),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        _headerButton(
          Icons.search,
          onTap: () => _openSearch(context, topics),
        ),

        const SizedBox(width: 10),

        _headerButton(
          Icons.notifications_none,
          onTap: () => _showNotifications(context),
        ),
      ],
    );
  }

  Widget _headerButton(
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          shape: BoxShape.circle,
          border: Border.all(
            color: teal.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: teal.withValues(alpha: 0.08),
              blurRadius: 12,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }

  // SEARCH

  Future<void> _openSearch(
    BuildContext context,
    List<GuideTopic> topics,
  ) async {
    final selectedTopic = await showDialog<GuideTopic>(
      context: context,
      builder: (dialogContext) {
        String query = '';

        return StatefulBuilder(
          builder: (context, setDialogState) {
            final filteredTopics = topics.where((topic) {
              return topic.title
                  .toLowerCase()
                  .contains(query.toLowerCase().trim());
            }).toList();

            return Dialog(
              backgroundColor: blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: teal.withValues(alpha: 0.35),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: 420,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: teal,
                            size: 27,
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Search First Aid Guides',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.pop(dialogContext);
                            },
                            icon: const Icon(
                              Icons.close,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        autofocus: true,
                        onChanged: (value) {
                          setDialogState(() {
                            query = value;
                          });
                        },
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search for a condition...',
                          hintStyle: const TextStyle(
                            color: Colors.white54,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: teal,
                          ),
                          filled: true,
                          fillColor:
                              Colors.white.withValues(alpha: 0.07),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color:
                                  teal.withValues(alpha: 0.25),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: teal,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Text(
                        query.isEmpty
                            ? 'Available Guides'
                            : '${filteredTopics.length} Results Found',
                        style: const TextStyle(
                          color: teal,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxHeight: 300,
                        ),
                        child: filteredTopics.isEmpty
                            ? const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(25),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.search_off,
                                        color: Colors.white54,
                                        size: 42,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        'No guides found.',
                                        style: TextStyle(
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : ListView.separated(
                                shrinkWrap: true,
                                itemCount: filteredTopics.length,
                                separatorBuilder: (_, _) {
                                  return Divider(
                                    color: Colors.white
                                        .withValues(alpha: 0.08),
                                  );
                                },
                                itemBuilder: (context, index) {
                                  final topic =
                                      filteredTopics[index];

                                  return ListTile(
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    leading: CircleAvatar(
                                      backgroundColor:
                                          teal.withValues(alpha: 0.12),
                                      child: Icon(
                                        iconForTopic(topic.id),
                                        color: teal,
                                      ),
                                    ),
                                    title: Text(
                                      topic.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                            FontWeight.w600,
                                      ),
                                    ),
                                    trailing: const Icon(
                                      Icons.arrow_forward_ios,
                                      color: teal,
                                      size: 15,
                                    ),
                                    onTap: () {
                                      Navigator.pop(
                                        dialogContext,
                                        topic,
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    if (selectedTopic != null && context.mounted) {
      Navigator.pushNamed(
        context,
        Routes.detail,
        arguments: selectedTopic,
      );
    }
  }

  // NOTIFICATIONS

  void _showNotifications(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: blue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: const Row(
          children: [
            Icon(
              Icons.notifications_active_outlined,
              color: teal,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Notifications will be available soon!',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // EMERGENCY BANNER

  Widget _emergencyBanner(BuildContext context) {
    return Container(
      height: 205,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: teal.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: teal.withValues(alpha: 0.12),
            blurRadius: 22,
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/first_aid_kit.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(color: blue);
            },
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  navy.withValues(alpha: 0.98),
                  navy.withValues(alpha: 0.83),
                  navy.withValues(alpha: 0.15),
                ],
                stops: const [0, 0.58, 1],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Emergency?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Get help immediately',
                  style: TextStyle(
                    color: Color(0xFFD2E5F4),
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 18),

                ElevatedButton.icon(
                  onPressed: () => _showEmergency(context),
                  icon: const Icon(Icons.call),
                  label: const Text('Call Emergency'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE

  Widget _sectionTitle(
    String title,
    String subtitle,
  ) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 29,
          decoration: BoxDecoration(
            color: teal,
            borderRadius: BorderRadius.circular(5),
            boxShadow: [
              BoxShadow(
                color: teal.withValues(alpha: 0.6),
                blurRadius: 12,
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Text(
          subtitle,
          style: const TextStyle(
            color: teal,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // TOPIC CARD

  Widget _topicCard(
    BuildContext context,
    GuideTopic topic,
  ) {
    final image = images[topic.id.toLowerCase()];

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.detail,
          arguments: topic,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFF75C9E5)
                .withValues(alpha: 0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: teal.withValues(alpha: 0.09),
              blurRadius: 16,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(21),
                ),
                child: SizedBox.expand(
                  child: image == null
                      ? _imagePlaceholder(topic)
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) {
                            return _imagePlaceholder(topic);
                          },
                        ),
                ),
              ),
            ),

            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      iconForTopic(topic.id),
                      color: teal,
                      size: 29,
                    ),

                    const SizedBox(height: 9),

                    Text(
                      topic.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Learn what to do',
                      style: TextStyle(
                        color: Color(0xFFB7CCDE),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.arrow_forward_ios,
                color: teal,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // IMAGE PLACEHOLDER

  Widget _imagePlaceholder(GuideTopic topic) {
    return Container(
      color: blue,
      child: Center(
        child: Icon(
          iconForTopic(topic.id),
          color: teal,
          size: 45,
        ),
      ),
    );
  }

  // QUICK ACCESS CARD

  Widget _quickCard(
    IconData icon,
    String title,
    Color color, {
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(19),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: color.withValues(alpha: 0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.08),
              blurRadius: 12,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 27,
            ),

            const SizedBox(width: 10),

            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // EMERGENCY DIALOG

  void _showEmergency(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
            color: teal.withValues(alpha: 0.4),
          ),
        ),
        title: const Text(
          'Emergency Numbers',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ambulance: 123',
              style: TextStyle(color: Colors.white),
            ),

            SizedBox(height: 14),

            Text(
              'Fire Department: 180',
              style: TextStyle(color: Colors.white),
            ),

            SizedBox(height: 14),

            Text(
              'Police: 122',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: teal),
            ),
          ),
        ],
      ),
    );
  }
}
