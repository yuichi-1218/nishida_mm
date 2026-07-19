import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class VehicleView extends StatelessWidget {
  const VehicleView({super.key});

  /// 1秒ごとに新しい車速データを生み出し続けるStream（擬似的な車載センサー）
  Stream<int> _speedStream() async* {
    final random = Random();
    int currentSpeed = 0;

    while (true) {
      // 1秒待つ処理
      await Future.delayed(const Duration(seconds: 1));

      // 前後の速度から少しだけ増減させる（リアルな挙動の再現）
      int change = random.nextInt(11) - 5; // -5 〜 +5
      currentSpeed = (currentSpeed + change).clamp(0, 180);

      // ★ Streamにデータを流し込む（出力する）キーワード
      yield currentSpeed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Center(
        child: StreamBuilder<int>(
          stream: _speedStream(), // 上で作ったStreamをセット
          builder: (context, snapshot) {
            // データがまだ届いていない場合の初期値
            int speed = snapshot.data ?? 0;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "VEHICLE STATUS",
                  style: TextStyle(
                    color: Color(0xFF8B949E),
                    fontSize: 16,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 30),
                // デジタルメーター表示
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      "$speed",
                      style: const TextStyle(
                        color: Color(0xFF00F5FF),
                        fontSize: 96,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace', // 数字の幅を固定してガタつきを防ぐ
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "km/h",
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ],
                ),
                // 簡易的なインジケータバー
                Container(
                  width: 300,
                  height: 8,
                  decoration: BoxDecoration(
                    color: const Color(0xFF30363D),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      Container(
                        // 速度に応じてバーの長さが動的に変わる（レスポンシブ配置）
                        width: (speed / 180) * 300,
                        height: 8,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00F5FF),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}




