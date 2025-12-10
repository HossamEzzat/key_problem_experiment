import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MaterialApp(home: KeyProblemExperiment()));
}

class KeyProblemExperiment extends StatefulWidget {
  const KeyProblemExperiment({super.key});

  @override
  State<KeyProblemExperiment> createState() => _KeyProblemExperimentState();
}

class _KeyProblemExperimentState extends State<KeyProblemExperiment> {
  // 1. قائمة البيانات (أسماء فقط)
  List<String> items = ['Item A', 'Item B'];

  // دالة لتبديل أماكن العناصر في القائمة
  void swapItems() {
    setState(() {
      final temp = items[0];
      items[0] = items[1];
      items[1] = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("المفاجئة بدون Keys 😱")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text("لاحظ ألوان المربعات جيداً ثم اضغط Swap", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 20),

          // عرض العناصر
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: items.map((item) {
                // ⚠️ كارثة: نقوم بإنشاء الويدجت بدون إعطاء Key
                return ColorfulTile(text: item);
              }).toList(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: swapItems,
        label: const Text("Swap (بدل الأماكن)"),
        icon: const Icon(Icons.swap_vert),
      ),
    );
  }
}

// ---------------------------------------------------------
// ويدجت "Stateful" تحتفظ بلون عشوائي خاص بها (State)
// ---------------------------------------------------------
class ColorfulTile extends StatefulWidget {
  final String text;

  // لاحظ: لم نطلب Key هنا
  const ColorfulTile({required this.text, super.key});

  @override
  State<ColorfulTile> createState() => _ColorfulTileState();
}

class _ColorfulTileState extends State<ColorfulTile> {
  late Color _myColor;

  @override
  void initState() {
    super.initState();
    // 2. توليد لون عشوائي مرة واحدة فقط عند إنشاء الـ State
    _myColor = Colors.primaries[Random().nextInt(Colors.primaries.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      height: 100,
      color: _myColor, // نستخدم اللون المحفوظ في الـ State
      alignment: Alignment.center,
      child: Text(
        widget.text, // نستخدم النص القادم من الـ Widget (البيانات)
        style: const TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}


// // ✅ التصحيح
// return ColorfulTile(
// key: ValueKey(item), // ربطنا الهوية بالنص "Item A" أو "Item B"
// text: item,
// );
