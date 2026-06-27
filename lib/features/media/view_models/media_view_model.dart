import "package:flutter/material.dart";
import "../models/song_model.dart";

class MediaViewModel extends ChangeNotifier {
  final List<SongModel> _playlist = [
    const SongModel(
      id: '1',
      title: 'Vitz Highway Cruising',
      artist: 'Midnight Drive',
      duration: '3:45',
      albumArtUrl: 'https://picsum.photos/seed/vitz/150/150',
    ),
    const SongModel(
      id: '2',
      title: 'KRUMP BUCK Session',
      artist: 'STREET BANDITZ',
      duration: '4:12',
      albumArtUrl: 'https://picsum.photos/seed/dance/150/150',
    ),
    const SongModel(
      id: '3',
      title: 'LLM Fine-tuning Beats',
      artist: 'Lafaek Corpus',
      duration: '2:58',
      albumArtUrl: 'https://picsum.photos/seed/tech/150/150',
    ),
    const SongModel(
      id: '4',
      title: 'Gifu to Toyota',
      artist: 'Route 153',
      duration: '5:20',
      albumArtUrl: 'https://picsum.photos/seed/road/150/150',
    ),
    const SongModel(
      id: '5',
      title: 'Aichi Industrial Beat',
      artist: 'Monozukuri Trio',
      duration: '3:33',
      albumArtUrl: 'https://picsum.photos/seed/factory/150/150',
    ),
  ];

  int _currentSongIndex = 0;
  bool _isPlaying = false;

  List<SongModel> get playlist => _playlist;
  SongModel get currentSong => _playlist[_currentSongIndex];
  bool get isPlaying => _isPlaying;

  void selectSong(int index) {
    if (index >= 0 && index < _playlist.length) {
      _currentSongIndex = index;
      _isPlaying = true;

      notifyListeners();
    }
  }

  void tooglePlay() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }
}
