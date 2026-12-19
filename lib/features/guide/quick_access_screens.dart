
import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

// App colors
const Color _navy = Color(0xFF061525);
const Color _teal = Color(0xFF28E0E0);
const Color _cardColor = Color(0xFF10263A);

// Shared AppBar
PreferredSizeWidget _buildQuickAccessAppBar(
  BuildContext context,
  String title,
) {
  return AppBar(
    backgroundColor: _navy,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: false,
    leading: IconButton(
      tooltip: 'Back',
      icon: const Icon(
        Icons.arrow_back_ios_new,
        color: _teal,
      ),
      onPressed: () => Navigator.pop(context),
    ),
    title: Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    ),
  );
}

// ======================================================
// FIRST AID KIT SCREEN
// ======================================================

class FirstAidKitScreen extends StatefulWidget {
  const FirstAidKitScreen({super.key});

  @override
  State<FirstAidKitScreen> createState() => _FirstAidKitScreenState();
}

class _FirstAidKitScreenState extends State<FirstAidKitScreen> {
  final List<String> _defaultItems = [
    'Adhesive bandages',
    'Sterile gauze pads',
    'Medical adhesive tape',
    'Disposable medical gloves',
    'Antiseptic wipes',
    'Sterile saline solution',
    'Blunt-tip medical scissors',
    'Tweezers',
    'Digital thermometer',
    'CPR face shield',
    'Emergency blanket',
    'Personal prescribed medications',
  ];

  final Set<String> _checkedItems = {};
  List<String> _customItems = [];

  late Box _box;

  @override
  void initState() {
    super.initState();

    _box = Hive.box('first_aid_kit');

    // Restore saved checked items.
    final savedChecked =
        (_box.get('checked_items', defaultValue: <String>[]) as List)
            .cast<String>();

    // Restore custom items.
    final savedCustom =
        (_box.get('custom_items', defaultValue: <String>[]) as List)
            .cast<String>();

    _checkedItems.addAll(savedChecked);
    _customItems = savedCustom;
  }

  List<String> get _allItems => [
        ..._defaultItems,
        ..._customItems,
      ];

  int get _completedCount => _allItems
      .where((item) => _checkedItems.contains(item))
      .length;

  double get _progress {
    if (_allItems.isEmpty) return 0;
    return _completedCount / _allItems.length;
  }

  Future<void> _saveCheckedItems() async {
    await _box.put(
      'checked_items',
      _checkedItems.toList(),
    );
  }

  Future<void> _saveCustomItems() async {
    await _box.put(
      'custom_items',
      _customItems,
    );
  }

  Future<void> _toggleItem(String item, bool checked) async {
    setState(() {
      if (checked) {
        _checkedItems.add(item);
      } else {
        _checkedItems.remove(item);
      }
    });

    await _saveCheckedItems();
  }

  Future<void> _addItem() async {
    final controller = TextEditingController();

    final newItem = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: _cardColor,
          title: const Text(
            'Add a new item',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Enter item name',
              hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: _teal),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: _teal, width: 2),
              ),
            ),
            onSubmitted: (value) {
              Navigator.pop(dialogContext, value);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _teal,
                foregroundColor: _navy,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, controller.text);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (newItem == null || newItem.trim().isEmpty) return;

    final item = newItem.trim();

    final alreadyExists = _allItems.any(
      (existing) => existing.toLowerCase() == item.toLowerCase(),
    );

    if (alreadyExists) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This item already exists.'),
        ),
      );
      return;
    }

    setState(() {
      _customItems.add(item);
    });

    await _saveCustomItems();
  }

  Future<void> _deleteCustomItem(String item) async {
    setState(() {
      _customItems.remove(item);
      _checkedItems.remove(item);
    });

    await _saveCustomItems();
    await _saveCheckedItems();
  }

  Future<void> _resetChecklist() async {
    setState(() {
      _checkedItems.clear();
    });

    await _saveCheckedItems();
  }

  Widget _buildProgressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF123D50),
            Color(0xFF10263A),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _teal.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.medical_services_outlined,
                color: _teal,
                size: 28,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Your First Aid Kit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Checklist progress',
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                '${(_progress * 100).round()}%',
                style: const TextStyle(
                  color: _teal,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 10,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(_teal),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$_completedCount of ${_allItems.length} items ready',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemTile(String item, {required bool isCustom}) {
    final isChecked = _checkedItems.contains(item);

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isChecked
              ? _teal.withValues(alpha: 0.45)
              : Colors.white10,
        ),
      ),
      child: CheckboxListTile(
        value: isChecked,
        activeColor: _teal,
        checkColor: _navy,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 2,
        ),
        title: Text(
          item,
          style: TextStyle(
            color: isChecked ? _teal : Colors.white,
            fontSize: 14,
            decoration:
                isChecked ? TextDecoration.lineThrough : null,
            decorationColor: _teal,
          ),
        ),
        secondary: isCustom
            ? IconButton(
                tooltip: 'Delete item',
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                ),
                onPressed: () => _deleteCustomItem(item),
              )
            : const Icon(
                Icons.medical_services_outlined,
                color: Colors.white38,
                size: 20,
              ),
        onChanged: (value) {
          _toggleItem(item, value ?? false);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navy,
      appBar: _buildQuickAccessAppBar(context, 'First Aid Kit'),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        backgroundColor: _teal,
        foregroundColor: _navy,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add Item',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 100),
          children: [
            _buildProgressCard(),
            const SizedBox(height: 25),

            const Text(
              'Essential Supplies',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Check the items you already have.',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 15),

            ..._defaultItems.map(
              (item) => _buildItemTile(
                item,
                isCustom: false,
              ),
            ),

            if (_customItems.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'Your Custom Items',
                style: TextStyle(
                  color: _teal,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ..._customItems.map(
                (item) => _buildItemTile(
                  item,
                  isCustom: true,
                ),
              ),
            ],

            const SizedBox(height: 15),
            OutlinedButton.icon(
              onPressed: _resetChecklist,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Checklist'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _teal,
                side: const BorderSide(color: _teal),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// SAFETY TIPS SCREEN
// ======================================================

class SafetyTipsScreen extends StatelessWidget {
  const SafetyTipsScreen({super.key});

  static const List<Map<String, dynamic>> _tips = [
    {
      'icon': Icons.visibility_outlined,
      'title': 'Check the Scene',
      'description':
          'Before helping, make sure the area is safe for you, the injured person, and others.',
    },
    {
      'icon': Icons.call_outlined,
      'title': 'Call for Help',
      'description':
          'Contact emergency services when needed. In Egypt, call ambulance number 123.',
    },
    {
      'icon': Icons.back_hand_outlined,
      'title': 'Use Protective Gloves',
      'description':
          'Wear disposable gloves when possible to reduce contact with blood and body fluids.',
    },
    {
      'icon': Icons.water_drop_outlined,
      'title': 'Treat Burns Safely',
      'description':
          'Cool a burn under cool running water. Do not apply ice, butter, or toothpaste.',
    },
    {
      'icon': Icons.personal_injury_outlined,
      'title': 'Avoid Moving Serious Injuries',
      'description':
          'Do not move someone with a suspected serious neck, back, or spinal injury unless there is immediate danger.',
    },
    {
      'icon': Icons.no_food_outlined,
      'title': 'Do Not Give Food or Drink',
      'description':
          'Avoid giving food or drinks to someone who is seriously injured or unconscious.',
    },
    {
      'icon': Icons.medication_outlined,
      'title': 'Do Not Guess with Medication',
      'description':
          'Never give someone medication unless it is appropriate and you know it is safe for them.',
    },
    {
      'icon': Icons.favorite_border,
      'title': 'Stay Calm',
      'description':
          'Speak calmly, reassure the person, and follow the instructions of emergency responders.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navy,
      appBar: _buildQuickAccessAppBar(context, 'Safety Tips'),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF123D50),
                  Color(0xFF10263A),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.health_and_safety_outlined,
                  color: _teal,
                  size: 35,
                ),
                SizedBox(height: 12),
                Text(
                  'Stay Safe. Be Prepared.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'A few simple precautions can make a big difference during an emergency.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          ..._tips.map(
            (tip) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _teal.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      tip['icon'] as IconData,
                      color: _teal,
                      size: 23,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tip['title'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tip['description'] as String,
                          style: const TextStyle(
                            color: Colors.white70,
                            height: 1.5,
                            fontSize: 13,
                          ),
                        ),
                      ],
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
}
