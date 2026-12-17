import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class MusicPlayer extends StatefulWidget {
  final String url;
  final double constraint;
  final String baseUrlImage;
  const MusicPlayer({
    super.key,
    required this.url,
    required this.constraint,
    required this.baseUrlImage,
  });

  @override
  State<MusicPlayer> createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  late AudioPlayer _audioPlayer;

  PlayerState _state = PlayerState.playing;

  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();
    _audioPlayer.play(UrlSource(widget.url));
    _audioPlayer.setVolume(1.0);
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => _state = state);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if (_state == PlayerState.playing) {
          await _audioPlayer.pause();
        } else {
          await _audioPlayer.resume();
        }
      },
      child: SizedBox(
        width: widget.constraint * .5,
        child: Image.asset("${widget.baseUrlImage}Rocola.gif"),
      ),
    );
  }
}
