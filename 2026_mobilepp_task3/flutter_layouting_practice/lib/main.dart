import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int task = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: task == 1
          ? task1()
          : task == 2
          ? task2()
          : task3(),
    );
  }
}

Widget redBox({double size = 120}) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: Colors.red,
      border: Border.all(color: Colors.black, width: 1),
    ),
  );
}

Widget task1() {
  return SafeArea(
    child: Stack(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Padding(padding: const EdgeInsets.all(20), child: redBox()),
        ),
        Align(alignment: Alignment.center, child: redBox()),
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(padding: const EdgeInsets.all(20), child: redBox()),
        ),
      ],
    ),
  );
}

Widget task2() {
  const double box = 120;
  const double gap = 0.3;

  return Center(
    child: SizedBox(
      width: box * 3 + gap * 2,
      height: box * 3 + gap * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: Offset(-(box + gap), -(box + gap)),
            child: redBox(size: box),
          ),
          Transform.translate(
            offset: Offset((box + gap), -(box + gap)),
            child: redBox(size: box),
          ),
          Transform.translate(
            offset: Offset(-((box / 2) + (gap / 2)) - 10, 0),
            child: redBox(size: box),
          ),
          Transform.translate(
            offset: Offset(((box / 2) + (gap / 2)) + 10, 0),
            child: redBox(size: box),
          ),
          Transform.translate(
            offset: Offset(0, (box + gap)),
            child: redBox(size: box),
          ),
        ],
      ),
    ),
  );
}

Widget task3() {
  return SafeArea(
    child: LayoutBuilder(
      builder: (context, c) {
        final boardSize = (c.maxWidth < c.maxHeight ? c.maxWidth : c.maxHeight);

        return Center(
          child: SizedBox(
            width: boardSize,
            height: boardSize,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: 64,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final isRed = (index + index ~/ 8) % 2 == 0;
                return Container(
                  decoration: BoxDecoration(
                    color: isRed ? Colors.red : Colors.white,
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                );
              },
            ),
          ),
        );
      },
    ),
  );
}
