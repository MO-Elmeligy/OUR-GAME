import 'package:flutter/material.dart';

// 3️⃣ Stats Allocation Screen
class StatsAllocationScreen extends StatefulWidget {
  const StatsAllocationScreen({super.key});

  @override
  State<StatsAllocationScreen> createState() => _StatsAllocationScreenState();
}

class _StatsAllocationScreenState extends State<StatsAllocationScreen> {
  int attack = 0;
  int defense = 0;
  int heal = 0;
  int magic = 0;

  int get remainingPoints => 100 - (attack + defense + heal + magic);

  // نسب التحويل
  final Map<String, int> multipliers = {
    'Attack': 20,
    'Defense': 20,
    'Heal': 100,
    'Magic': 10,
  };

  void updateStat(String stat, int value) {
    setState(() {
      switch (stat) {
        case 'Attack':
          attack = value;
          break;
        case 'Defense':
          defense = value;
          break;
        case 'Heal':
          heal = value;
          break;
        case 'Magic':
          magic = value;
          break;
      }
    });
  }

  Widget statSlider(String label, int value) {
    return Column(
      children: [
        Text(
          "$label: ${value * multipliers[label]!}", // عرض القيمة الفعلية مباشرة
          style: const TextStyle(fontSize: 16),
        ),
        Slider(
          value: value.toDouble(),
          min: 0,
          max: 100,
          divisions: 100,
          label: "${value * multipliers[label]!}", // التولتيب اللي بيظهر فوق
          onChanged: (newValue) {
            if ((attack + defense + heal + magic - value + newValue.toInt()) <=
                100) {
              updateStat(label, newValue.toInt());
            }
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Allocate Stats")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Remaining Points: $remainingPoints",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            statSlider("Attack", attack),
            statSlider("Defense", defense),
            statSlider("Heal", heal),
            statSlider("Magic", magic),
            const Spacer(),
            ElevatedButton(
              onPressed: remainingPoints == 0
                  ? () {
                      // القيم النهائية
                      final actualAttack = attack * multipliers['Attack']!;
                      final actualDefense = defense * multipliers['Defense']!;
                      final actualHeal = heal * multipliers['Heal']!;
                      final actualMagic = magic * multipliers['Magic']!;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "Attack: $actualAttack, Defense: $actualDefense, Heal: $actualHeal, Magic: $actualMagic"),
                        ),
                      );
                    }
                  : null,
              child: const Text("Start Game"),
            ),
          ],
        ),
      ),
    );
  }
} 