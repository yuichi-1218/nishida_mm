import 'package:flutter/material.dart';


class SideNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const SideNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    // 画面の高さに応じてアイコンのサイズや余白を柔軟に調整するためのアプローチ
    final double screenHeight = MediaQuery.of(context).size.height;
    final double iconSize = screenHeight > 480 ? 36.0 : 28.0;

    return Container(
      width: 90,
      decoration: const BoxDecoration(
        color: Color(0xFF161B22), // ★ Container直下から移動！
        border: Border(
          right: BorderSide(color: Color(0xFF30363D), width: 1), // 右側にだけ線を引く
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(
            index: 0,
            icon: Icons.map_outlined,
            activeIcon: Icons.map,
            label: 'マップ',
          ),
          _buildNavItem(
            index: 1,
            icon: Icons.music_note_outlined,
            activeIcon: Icons.music_note,
            label: 'メディア',
          ),
          _buildNavItem(
            index: 2,
            icon: Icons.directions_car_outlined,
            activeIcon: Icons.directions_car,
            label: '車両情報',
          ),
          _buildNavItem(
            index: 3,
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings,
            label: '設定',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    final bool isSelected = selectedIndex == index;

    return Tooltip(
      message: label,
      child: IconButton(
        iconSize: 36,
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Icon(
            isSelected ? activeIcon : icon,
            key: ValueKey<bool>(isSelected),
            color: isSelected
                ? const Color(0xFF00F5FF)
                : const Color(0xFF8B949E),
          ),
        ),
        onPressed: () => onDestinationSelected(index),
      ),
    );
  }
}
