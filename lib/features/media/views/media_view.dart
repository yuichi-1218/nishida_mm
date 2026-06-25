import "package:flutter/material.dart";
import "../models/song_model.dart";

class MediaView extends StatelessWidget {
  MediaView({super.key});

  // サンプルデータ（実運用ではViewModelやデータベースから取得します）
  static const List<SongModel> _dummyPlaylist = [
    SongModel(
      id: '1',
      title: 'Drive into the Future',
      artist: 'Cyber Cruise',
      duration: '3:45',
      albumArtUrl:
          'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=150',
    ),
    SongModel(
      id: '3',
      title: 'Hybrid Pulse',
      artist: 'Eco Engine',
      duration: '2:58',
      albumArtUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=150',
    ),
    SongModel(
      id: '4',
      title: 'Gifu Forest Breeze',
      artist: 'Local Acoustic',
      duration: '5:20',
      albumArtUrl:
          'https://images.unsplash.com/photo-1448375240586-882707db888b?w=150',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Row(
        children: [
          // 左側：音楽プレイヤーコントロール（画面の45%を使用）
          Expanded(
            flex: 45,
            child: PlayerConsole(
              currentSong: _dummyPlaylist[1], // 一旦1曲目を表示
            ),
          ),

          // 中央の区切り線
          VerticalDivider(color: const Color(0xFF30363D), width: 1),

          // 右側：プレイリスト（残りの55%を使用し、ListView.builderで描画）
          Expanded(flex: 55, child: PlaylistView(playlist: _dummyPlaylist)),
        ],
      ),
    );
  }
}

class PlayerConsole extends StatelessWidget {
  final SongModel currentSong;
  const PlayerConsole({super.key, required this.currentSong});

  @override
  Widget build(BuildContext context) {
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
                image: NetworkImage(currentSong.albumArtUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            currentSong.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            currentSong.artist,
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
  final List<SongModel> playlist;

  const PlaylistView({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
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
          onTap: () => (),
        );
      },
    );
  }
}
