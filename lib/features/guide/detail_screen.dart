
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/topic_icons.dart';
import '../../data/guide_topic.dart';
import '../bookmarks/bookmarks_cubit.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.topic,
  });

  final GuideTopic topic;

  static const Color _navy = Color(0xFF061525);
  static const Color _teal = Color(0xFF28E0E0);
  static const Color _card = Color(0xFF10263A);

  // IMAGE PATHS

  String _getImagePath() {
    const imagePaths = {
      'cpr': 'assets/images/first_aid/cpr.png',
      'choking': 'assets/images/first_aid/choking.png',
      'burns': 'assets/images/first_aid/burns.png',
      'bleeding': 'assets/images/first_aid/bleeding.png',
      'car_crash': 'assets/images/first_aid/car_crash.png',
    };

    return imagePaths[topic.id] ?? topic.image.trim();
  }

  // ANIMATED SECTION

  Widget _animatedSection(Widget child, {int delay = 0}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 550 + delay),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  // IMAGE PLACEHOLDER

  Widget _imagePlaceholder() {
    return Container(
      color: _card,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            iconForTopic(topic.id),
            size: 75,
            color: _teal,
          ),
          const SizedBox(height: 12),
          const Text(
            'First Aid Guide',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // HERO

  Widget _buildHero() {
    final imagePath = _getImagePath();

    final isNetworkImage =
        imagePath.startsWith('http://') ||
        imagePath.startsWith('https://');

    Widget image;

    if (imagePath.isEmpty) {
      image = _imagePlaceholder();
    } else if (isNetworkImage) {
      image = Image.network(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('Network image error: $error');
          return _imagePlaceholder();
        },
      );
    } else {
      image = Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('Asset image error: $imagePath - $error');
          return _imagePlaceholder();
        },
      );
    }

    return Container(
      height: 290,
      width: double.infinity,
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: _teal.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: _teal.withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          image,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  _navy.withValues(alpha: 0.15),
                  _navy.withValues(alpha: 0.95),
                ],
                stops: const [0.25, 0.55, 1],
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: _teal,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    topic.category.toUpperCase(),
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  topic.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'First Aid Emergency Guide',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SECTION HEADER

  Widget _buildSectionHeader(
    String title,
    IconData icon, {
    Color color = _teal,
    String? subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE CARD

  Widget _buildSectionCard({
    required Widget child,
    Color? borderColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: borderColor ?? Colors.white10,
        ),
      ),
      child: child,
    );
  }

  // SYMPTOMS

  Widget _buildSymptoms() {
    if (topic.symptoms.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Signs & Symptoms',
            Icons.health_and_safety_outlined,
            subtitle: 'Common signs to look out for',
          ),
          ...topic.symptoms.map(
            (symptom) => Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: _teal,
                    size: 19,
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      symptom,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // STEPS

  Widget _buildSteps() {
    return _buildSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'First Aid Steps',
            Icons.format_list_numbered,
            subtitle: 'Follow these steps carefully',
          ),
          ...List.generate(topic.steps.length, (index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _teal.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: _teal,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        topic.steps[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          height: 1.65,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // BULLET ITEM

  Widget _buildBullet(
    String value, {
    required IconData icon,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WARNINGS

  Widget _buildWarnings() {
    if (topic.warnings.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSectionCard(
      borderColor: Colors.orangeAccent.withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Important Warnings',
            Icons.warning_amber_rounded,
            color: Colors.orangeAccent,
            subtitle: 'Please read before helping',
          ),
          ...topic.warnings.map(
            (warning) => _buildBullet(
              warning,
              icon: Icons.info_outline,
              color: Colors.orangeAccent,
            ),
          ),
        ],
      ),
    );
  }

  // WHAT NOT TO DO

  Widget _buildWhatNotToDo() {
    if (topic.whatNotToDo.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSectionCard(
      borderColor: Colors.redAccent.withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'What NOT to Do',
            Icons.do_not_disturb_on_outlined,
            color: Colors.redAccent,
            subtitle: 'Avoid these common mistakes',
          ),
          ...topic.whatNotToDo.map(
            (item) => _buildBullet(
              item,
              icon: Icons.close_rounded,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  // EMERGENCY CARD

  Widget _buildEmergencyCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFF49232B),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.redAccent.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.emergency,
                color: Colors.redAccent,
                size: 27,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'When to Call an Ambulance',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            topic.whenToCallAmbulance,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 17),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                Icon(Icons.call, color: Colors.white, size: 23),
                SizedBox(width: 12),
                Text(
                  'Egypt Ambulance: 123',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // VIDEO ACTION

  Future<void> _openVideo(BuildContext context) async {
    final videoUrl = topic.videoUrl.trim();

    if (videoUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This educational video is not available yet.'),
        ),
      );
      return;
    }

    final uri = Uri.tryParse(videoUrl);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This video link is not valid.'),
        ),
      );
      return;
    }

    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the video link.'),
          ),
        );
      }
    } catch (error) {
      debugPrint('Video launch error: $error');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Something went wrong while opening the video.',
            ),
          ),
        );
      }
    }
  }

  // VIDEO SECTION

  Widget _buildVideoSection(BuildContext context) {
    final videoUrl = topic.videoUrl.trim();
    final hasVideo = videoUrl.isNotEmpty;

    // DEBUG LOGS
    debugPrint('========== VIDEO DEBUG ==========');
    debugPrint('Topic ID: ${topic.id}');
    debugPrint('Video URL: "$videoUrl"');
    debugPrint('Has Video: $hasVideo');
    debugPrint('=================================');

    return _buildSectionCard(
      borderColor: _teal.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            'Watch & Learn',
            Icons.ondemand_video_outlined,
            subtitle: 'Learn through a visual demonstration',
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _navy,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _teal.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              children: [
                Container(
                  height: 105,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _teal.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.ondemand_video_rounded,
                        color: _teal.withValues(alpha: 0.25),
                        size: 75,
                      ),
                      Container(
                        width: 54,
                        height: 54,
                        decoration: const BoxDecoration(
                          color: _teal,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: _navy,
                          size: 38,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 17),
                Text(
                  hasVideo
                      ? 'Watch Educational Video'
                      : 'Video Coming Soon',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 7),
                Text(
                  hasVideo
                      ? 'Watch a visual demonstration about ${topic.title}.'
                      : 'An educational video for this topic will be available soon.',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 17),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: hasVideo
                        ? () => _openVideo(context)
                        : null,
                    icon: Icon(
                      hasVideo
                          ? Icons.play_circle_fill_rounded
                          : Icons.hourglass_empty_rounded,
                    ),
                    label: Text(
                      hasVideo ? 'Watch Video' : 'Not Available Yet',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: hasVideo
                          ? _teal
                          : Colors.white12,
                      foregroundColor: hasVideo
                          ? _navy
                          : Colors.white70,
                      disabledBackgroundColor: Colors.white12,
                      disabledForegroundColor: Colors.white54,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline,
                color: _teal,
                size: 17,
              ),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Educational videos do not replace professional first aid training or emergency medical assistance.',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // INFORMATION SOURCE

  Widget _buildSource() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.menu_book_outlined,
            color: _teal,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Information Source',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.source,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // MAIN SCREEN

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navy,
      appBar: AppBar(
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Emergency Guide',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          BlocBuilder<BookmarksCubit, Set<String>>(
            builder: (context, saved) {
              final isSaved = saved.contains(topic.id);

              return IconButton(
                tooltip: isSaved ? 'Remove from saved' : 'Save',
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? _teal : Colors.white,
                ),
                onPressed: () {
                  context.read<BookmarksCubit>().toggle(topic.id);
                },
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 30),
        children: [
          _animatedSection(_buildHero()),
          const SizedBox(height: 23),
          _animatedSection(_buildSymptoms(), delay: 80),
          _animatedSection(_buildSteps(), delay: 140),
          _animatedSection(_buildWarnings(), delay: 180),
          _animatedSection(_buildWhatNotToDo(), delay: 220),
          _animatedSection(_buildEmergencyCard(), delay: 260),
          _animatedSection(
            _buildVideoSection(context),
            delay: 300,
          ),
          _animatedSection(_buildSource(), delay: 340),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Stay safe. Be prepared. ❤️',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
