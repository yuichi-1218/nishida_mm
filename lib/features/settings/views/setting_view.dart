import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // ★追加
import '../view_models/settings_view_model.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    final viewModel = context.watch<SettingsViewModel>();
    final bool isEcoOn = viewModel.isEcoModeOn;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "SYSTEM SETTINGS",
              style: TextStyle(
                color: Color(0xFF8B949E),
                fontSize: 16,
                letterSpacing: 4,
              ),
            ),

            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF30363D)),
              ),

              child: Row(
                children: [
                  Icon(Icons.eco, color: Colors.greenAccent),

                  SizedBox(width: 16),
                  Expanded(
                    child: const Text(
                      "ハイブリッド・エコモード",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  ToggleButtons(
                    // 選択されている時の色（ONなら青、OFFならグレーになるように実務では制御します）
                    selectedColor: Colors.black,
                    fillColor: const Color(0xFF00F5FF),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),

                    // 今は「ON」だけが選択されている状態（[true, false]）にしておきます
                    isSelected: [isEcoOn, !isEcoOn],
                    onPressed: (int index) {
                      final newValue = (index == 0);

                      context.read<SettingsViewModel>().setEcoMode(newValue);
                    },
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text("ON"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text("OFF"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
