
class GuideTopic {
  const GuideTopic({
    required this.id,
    required this.category,
    required this.title,
    required this.steps,
    required this.warnings,
    required this.whenToCallAmbulance,
    required this.image,
    required this.source,
    this.symptoms = const [],
    this.whatNotToDo = const [],
    this.videoUrl = '',
  });

  final String id;
  final String category;
  final String title;
  final String whenToCallAmbulance;
  final String image;
  final String source;

  final List<String> steps;
  final List<String> warnings;

  // New fields
  final List<String> symptoms;
  final List<String> whatNotToDo;
  final String videoUrl;

  factory GuideTopic.fromMap(Map<dynamic, dynamic> m) {
    return GuideTopic(
      id: m['id'] as String,
      category: m['category'] as String,
      title: m['title'] as String,
      steps: List<String>.from(m['steps'] as List),
      warnings: List<String>.from(m['warnings'] as List),
      whenToCallAmbulance: m['whenToCallAmbulance'] as String,
      image: m['image'] as String? ?? '',
      source: m['source'] as String,
      symptoms: List<String>.from(
        m['symptoms'] as List? ?? [],
      ),
      whatNotToDo: List<String>.from(
        m['whatNotToDo'] as List? ?? [],
      ),
      videoUrl: m['videoUrl'] as String? ?? '',
    );
  }
}
