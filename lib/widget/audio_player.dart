import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

import 'app-card.dart';

class SoundPlayer extends StatefulWidget {
  final String? url;
  final bool? fromFile;
  final bool? blackText;
  const SoundPlayer({super.key, this.url, this.fromFile, this.blackText});

  @override
  State<SoundPlayer> createState() => _SoundPlayerState();
}

class _SoundPlayerState extends State<SoundPlayer> with WidgetsBindingObserver {
  final AudioPlayer _audioPlayer = AudioPlayer();
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isPlaying = false;

  Future<void> _playSound() async {
    await init();
    if(widget.fromFile == true){
      await _audioPlayer.play(DeviceFileSource(widget.url ?? "", mimeType: 'audio/wav'));
    }else{
      await _audioPlayer.play(UrlSource(widget.url ?? "", mimeType: 'audio/wav'));
    }
  }

  Future<void> _stopSound() async {
    await _audioPlayer.stop();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if(state != AppLifecycleState.resumed){
      if(_isPlaying){
        _stopSound();
      }
    }
    super.didChangeAppLifecycleState(state);
  }

  bool isLoading = false;

  init()async{
    setState(() {
      isLoading = true;
    });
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
      _audioPlayer.state;
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    init();
    super.initState();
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
          padding: 5.sp.padA,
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
              size: 24.sp,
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
                      alignment: Alignment.centerLeft,
                      children: [
                        AppCard(
                          heights: 2.5.sp,
                          widths: width,
                          color: const Color(0xFFF0EBEB),
                        ),
                        AppCard(
                          heights: 9.sp,
                          widths: width * progress,
                          color: primaryColor,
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
        isLoading? const CircularProgressIndicator():
        AppText(
          "${_isPlaying ? "${_formatDuration(_position)} / " : ""}${_formatDuration(_duration)}",
          isBold: true,
          color: widget.blackText == true? null : Colors.white,
          size: 10.sp,
        ),
      ],
    );
  }

}

class AudioRecorders extends StatefulWidget {
  final Function(String) getAudio;
  const AudioRecorders({super.key, required this.getAudio});

  @override
  State<AudioRecorders> createState() => _AudioRecorderState();
}

class _AudioRecorderState extends State<AudioRecorders> {
  late Record audioRecorder;
  bool isRecording = false;
  bool permissionGranted = false;
  Timer? timer;
  int remainingSeconds = 60;
  String audioPath = "";

  Future<void> init() async {
    if (await audioRecorder.hasPermission()) {
      permissionGranted = true;
    } else {
      permissionGranted = false;
      PermissionStatus value = await Permission.microphone.request();
      if (value.isGranted == true) {
        permissionGranted = true;
      } else {
        permissionGranted = false;
      }
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    audioRecorder = Record();
    init();
  }

  Future<String> _saveAudioFile(String audio) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = audio.split('/').last;
      final newPath = '${directory.path}/$fileName';
      final file = File(Uri.parse(audio).path); // Use Uri.parse to handle file URL
      if (await file.exists()) {
        await file.copy(newPath);
        debugPrint("Audio file saved at: $newPath");
        return newPath;
      } else {
        throw Exception("Audio file not found: $audio");
      }
    } catch (e) {
      throw Exception("Error saving audio file: $e");
    }
  }

  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        stopRecorder();
      }
    });
  }

  Future<void> stopRecorder() async {
    try {
      String? audio = await audioRecorder.stop();
      if (audio != null) {
        String savedPath = await _saveAudioFile(audio);
        setState(() {
          audioPath = savedPath;
        });
        // Send recorded sound out
        setState(() {
          isRecording = false;
          timer?.cancel();
          remainingSeconds = 60;
        });
        widget.getAudio(audioPath);
        debugPrint("Recorded audio path: $audioPath");
      }
    } catch (err) {
      debugPrint("Error stopping sound: $err");
    }
  }

  Future<void> startRecorder() async {
    if (permissionGranted) {
      try {
        await audioRecorder.start(encoder: AudioEncoder.wav);
        _startTimer();
        setState(() {
          isRecording = true;
        });
      } catch (err) {
        debugPrint("Error starting sound: $err");
      }
    }
  }

  @override
  void dispose() {
    audioRecorder.dispose();
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      bordered: true,
      borderWidth: 2.sp,
      borderColor: Theme.of(context).colorScheme.secondary,
      child: Row(
        children: [
          Container(
            padding: 5.sp.padA,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor,
            ),
            child: InkWell(
              onTap: isRecording ? stopRecorder : startRecorder,
              child: Icon(
                isRecording ? Icons.stop : Icons.mic,
                color: Colors.white,
                size: 24.sp,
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
                    double progress = remainingSeconds > 0
                        ? (60 - remainingSeconds) / 60
                        : 0;
                    return SizedBox(
                      height: 9.sp,
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          AppCard(
                            heights: 2.5.sp,
                            widths: width,
                            color: const Color(0xFFF0EBEB),
                          ),
                          AppCard(
                            heights: 9.sp,
                            widths: width * progress,
                            color: primaryColor,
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
            isRecording ? "$remainingSeconds / 60" : "",
            isBold: true,
            color: Colors.black,
            size: 10.sp,
          ),
        ],
      ),
    );
  }
}

