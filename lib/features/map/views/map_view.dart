import 'package:flutter/material.dart';

class MapView extends StatelessWidget {
  const MapView({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Stack(
        children: [
          const MapBackground(),

          const Positioned(top: 20, left: 20, child: NavigationOverlay()),

          const Positioned(bottom: 20, right: 20, child: MapControls()),
        ],
      ),
    );
  }
}

class MapBackground extends StatelessWidget {
  const MapBackground({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: double.infinity,
      height: double.infinity,

      decoration: BoxDecoration(
        color: const Color(0xFF0D117),
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=1200&q=80',
          ),
          opacity: 0.1,
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Text(
          "GPS 信号受信中...",
          style: TextStyle(
            color: Colors.blueGrey[700],
            fontSize: 16,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}

class NavigationOverlay extends StatelessWidget {
  const NavigationOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22).withOpacity(0.9), // 背景透過で地図を少し透かす
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF30363D), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.turn_right, size: 48, color: Color(0xFF00F5FF)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  "300 m 先 右方向",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "トヨタ町方面",
                  style: TextStyle(color: Color(0xFF8B949E), fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MapControls extends StatelessWidget {
  const MapControls({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildControlButton(icon: Icons.add, onPressed: () {}),
        const SizedBox(height: 12),
        _buildControlButton(icon: Icons.remove, onPressed: () {}),
        const SizedBox(height: 12),
        _buildControlButton(
          icon: Icons.my_location,
          onPressed: () {},
          isAccent: true,
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isAccent = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isAccent ? const Color(0xFF00F5FF) : const Color(0xFF161B22),
        shape: BoxShape.circle,
        border: Border.all(
          color: isAccent ? Colors.transparent : const Color(0xFF30363D),
          width: 1,
        ),
      ),
      child: IconButton(
        icon: Icon(icon, color: isAccent ? Colors.black : Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}
