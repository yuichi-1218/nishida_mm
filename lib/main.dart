import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: MainDashboard(),
    );
  }
}

class MainDashboard extends StatefulWidget {
  MainDashboard({super.key});

  State<MainDashboard> createState() => _MainDashboard();
}

class _MainDashboard extends State<MainDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Row(
        children: [
          Container(
            width: 90,
            color: const Color(0xFF1A1A1A),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.map,
                    size: 36,
                    color: _selectedIndex == 0 ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () => setState(() => _selectedIndex = 0),
                ),

                IconButton(
                  icon: Icon(
                    Icons.music_note,
                    size: 36,
                    color: _selectedIndex == 1 ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () => setState(() => _selectedIndex = 1),
                ),

                IconButton(
                  icon: Icon(
                    Icons.directions_car,
                    size: 36,
                    color: _selectedIndex == 2 ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () => setState(() => _selectedIndex = 2),
                ),

                IconButton(
                  icon: Icon(
                    Icons.settings,
                    size: 36,
                    color: _selectedIndex == 3 ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () => setState(() => _selectedIndex = 3),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.black,
              child: Center(
                child: Text(
                  _getAppTitle(_selectedIndex),
                  style: const TextStyle(color: Colors.white, fontSize: 32),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _getAppTitle(int index) {
  switch (index) {
    case 0:
      return "マップ画面 (準備中)";
    case 1:
      return "マルチメディア画面";
    case 2:
      return "車両情報画面";
    case 3:
      return "設定画面";
    default:
      return "";
  }
}
