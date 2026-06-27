import "package:flutter/material.dart";
import "package:nishida_mm/features/media/view_models/media_view_model.dart";
import "package:provider/provider.dart";
import "../models/song_model.dart";

class MediaView extends StatelessWidget {
  MediaView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MediaViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Row(
        children: [
          // 左側：音楽プレイヤーコントロール（画面の45%を使用）
          Expanded(
            flex: 45,
            child: PlayerConsole(viewModel: viewModel),
          ), // 一旦1曲目を表示
          // 中央の区切り線
          VerticalDivider(color: const Color(0xFF30363D), width: 1),

          // 右側：プレイリスト（残りの55%を使用し、ListView.builderで描画）
          Expanded(flex: 55, child: PlaylistView(viewModel: viewModel)),
        ],
      ),
    );
  }
}

class PlayerConsole extends StatelessWidget {
  final MediaViewModel viewModel;
  const PlayerConsole({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final song = viewModel.currentSong; // ViewModelから現在の曲を取得
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF161B22),
              image: DecorationImage(
                image: NetworkImage(song.albumArtUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            song.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            song.artist,
            style: const TextStyle(color: Color(0xFF8B949E), fontSize: 16),
          ),
          const SizedBox(height: 20),
          // 再生バー（シミュレータ用の一旦静的なプログレスバー）
          Slider(
            value: 0.3,
            activeColor: const Color(0xFF00F5FF),
            inactiveColor: const Color(0xFF30363D),
            onChanged: (value) {},
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.skip_previous,
                  color: Colors.white,
                  size: 36,
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 20),
              CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFF00F5FF),
                child: IconButton(
                  icon: const Icon(
                    Icons.play_arrow,
                    color: Colors.black,
                    size: 32,
                  ),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const Icon(
                  Icons.skip_next,
                  color: Colors.white,
                  size: 36,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PlaylistView extends StatelessWidget {
  final MediaViewModel viewModel;
  const PlaylistView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final playlist = viewModel.playlist;
    // TODO: implement build
    return ListView.builder(
      itemCount: playlist.length,
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemBuilder: (context, index) {
        final song = playlist[index];

        return ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              song.albumArtUrl,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            song.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            song.artist,
            style: const TextStyle(color: Color(0xFF8B949E)),
          ),
          trailing: Text(
            song.duration,
            style: const TextStyle(color: Color(0xFF8B949E)),
          ),
          onTap: () => context.read<MediaViewModel>().selectSong(index),
        );
      },
    );
  }
}
