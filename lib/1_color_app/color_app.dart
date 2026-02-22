import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, 
  home: const Home()));
}

enum CardType { red, green, yellow, blue }

class ColorInfo {
  final CardType type;
  final Color color;

  ColorInfo(this.type, this.color);
}

final List<ColorInfo> colors = [
  ColorInfo(CardType.red, Colors.red),
  ColorInfo(CardType.green, Colors.green),
  ColorInfo(CardType.yellow, Colors.yellow),
  ColorInfo(CardType.blue, Colors.blue),
];

class CountController extends ChangeNotifier {
  final Map<CardType, int> counts = {};

  CountController() {
    for (final c in colors) {
      counts[c.type] = 0;
    }
  }

  void incrementCount(CardType color) {
    counts[color] = counts[color]! + 1;
    notifyListeners();
  }
}

final CountController countController = CountController();

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0
          ? const ColorTapsScreen()
          : const StatisticsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: 'Taps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Taps')),
      body: ListenableBuilder(
        listenable: countController,
        builder: (context, child) {
          return Column(
            children: [
              for (final c in colors)
                ColorTap(
                  color: c,
                  tapCount: countController.counts[c.type]!,
                  onTap: () => countController.incrementCount(c.type),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final ColorInfo color;
  final int tapCount;
  final VoidCallback onTap;

  const ColorTap({
    super.key,
    required this.color,
    required this.tapCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.color,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        height: 100,
        child: Center(
          child: Text(
            'Taps: $tapCount',
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: ListenableBuilder(
        listenable: countController,
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final c in colors)
                  Text(
                    '${c.type.name}: ${countController.counts[c.type]} taps',
                    style: const TextStyle(fontSize: 24),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
