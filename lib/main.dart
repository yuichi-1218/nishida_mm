import 'package:flutter/material.dart';
import 'package:nishida_mm/features/vehicle/meter_widget.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import './shared/widgets/side_navigation_bar.dart';
import './features/map/views/map_view.dart';
import './features/media/views/media_view.dart';
import 'features/media/view_models/media_view_model.dart';
import 'features/vehicle/views/vehicle_view.dart';
import 'features/settings/views/setting_view.dart';
import 'features/settings/view_models/settings_view_model.dart';
import 'features/vehicle/meter_widget.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('settingsBox');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MediaViewModel()),
        ChangeNotifierProvider(create: (_) => SettingsViewModel()),
      ],
      child: const MyApp(),
    ),
  );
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
      //return VehicleView();
      return MeterWidget();
    case 3:
      return SettingsView();
    default:
      return Center(child: Text('コンテンツエリア:No Selected'));
  }
}
