import 'package:flutter/material.dart';
import './shared/widgets/side_navigation_bar.dart';
import './features/map/views/map_view.dart';
import './features/media/views/media_view.dart';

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
          SideNavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          Expanded(
            child: Container(
              color: Colors.black,
              child: _getAppTitle(_selectedIndex),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _getAppTitle(int index) {
  switch (index) {
    case 0:
      return MapView();
    case 1:
      return MediaView();
    case 2:
      return Center(child: Text('コンテンツエリア:車両情報画面'));
    case 3:
      return Center(child: Text('コンテンツエリア:設定画面'));
    default:
      return Center(child: Text('コンテンツエリア:No Selected'));
  }
}
