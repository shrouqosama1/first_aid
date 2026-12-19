import 'package:material_ui/material_ui.dart';

import '../data/guide_topic.dart';
import '../features/placeholders.dart';
import 'magic_background.dart';
import 'shell.dart';

class Routes {
  static const home = '/';
  static const detail = '/detail';
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  return MaterialPageRoute(
    settings: settings,
    // Every page gets its own opaque night-sky background.
    builder: (_) => MagicBackground(
      child: switch (settings.name) {
        Routes.detail => DetailScreen(topic: settings.arguments as GuideTopic),
        _ => const Shell(),
      },
    ),
  );
}
