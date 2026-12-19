import 'package:material_ui/material_ui.dart';

IconData iconForTopic(String id) => switch (id) {
      'cpr' => Icons.favorite,
      'choking' => Icons.air,
      'burns' => Icons.local_fire_department,
      'bleeding' => Icons.bloodtype,
      'car_crash' => Icons.car_crash,
      _ => Icons.medical_services,
    };

IconData iconForCategory(String category) => switch (category) {
      'Life-threatening' => Icons.monitor_heart,
      'Injuries' => Icons.healing,
      'Emergencies' => Icons.emergency,
      _ => Icons.folder_open,
    };
