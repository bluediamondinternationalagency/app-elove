import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/apptexts.dart';

import 'app-card.dart';

class SoundPlayer extends StatefulWidget {
  final String? url;
  final bool? fromFile;
  final bool? blackText;
  const SoundPlayer({super.key, this.url, this.fromFile, this.blackText});

  @override
  State<SoundPlayer> createState() => _SoundPlayerState();
}

class _SoundPlayerState extends State<SoundPlayer> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isPlaying = false;

  Future<void> _playSound() async {
    if(widget.fromFile == true){
      await _audioPlayer.play(DeviceFileSource(widget.url ?? "", mimeType: 'audio/wav'));
    }else{
      await _audioPlayer.play(UrlSource(widget.url ?? ""));
    }
  }

  Future<void> _stopSound() async {
    await _audioPlayer.stop();
  }

  @override
  void initState() {
    super.initState();
    if (widget.url != null) {
      _audioPlayer.onDurationChanged.listen((duration) {
        setState(() {
          _duration = duration;
        });
      });
      _audioPlayer.onPositionChanged.listen((position) {
        setState(() {
          _position = position;
        });
      });
      _audioPlayer.onPlayerStateChanged.listen((state) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });
      });
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return [if (duration.inHours > 0) hours, minutes, seconds].join(':');
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 20.sp,
          width: 20.sp,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFDD3535),
          ),
          child: InkWell(
            onTap: widget.url !=null? (_isPlaying ? _stopSound : _playSound) : (){},
            child: Icon(
              _isPlaying ? Icons.pause : Icons.play_arrow_rounded,
              color: Colors.white,
              size: 14.sp,
            ),
          ),
        ),
        10.sp.sbW,
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              LayoutBuilder(
                builder: (_, constraints) {
                  double width = constraints.maxWidth;
                  double progress = _duration.inMilliseconds > 0
                      ? _position.inMilliseconds / _duration.inMilliseconds
                      : 0;
                  return SizedBox(
                    height: 9.sp,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AppCard(
                          heights: 2.5.sp,
                          widths: width,
                          color: const Color(0xFFF0EBEB),
                        ),
                        AppCard(
                          heights: 9.sp,
                          widths: width * progress,
                          color: const Color(0xFFB194DD),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        10.sp.sbW,
        AppText(
          "${_isPlaying ? "${_formatDuration(_position)} / " : ""}${_formatDuration(_duration)}",
          isBold: true,
          color: widget.blackText == true? null : Colors.white,
          size: 10.sp,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
