import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

import '../utils/app_logger.dart';
import '../utils/widget_extensions.dart';

class VideoWidget extends StatefulWidget {
  final String url;
  const VideoWidget({super.key, required this.url});

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  VideoPlayerController? _controller;
  bool _isPlaying = false;
  bool _isLoading = true;
  final bool _initalized = false;
  double _soundVolume = 1.0;

  @override
  void initState() {
    _hasInitialized(false);
    _initializeVideo();
    super.initState();
  }

  void startLoading() {
    setState(() {
      _isLoading = true;
    });
  }

  void stopLoading() {
    setState(() {
      _isLoading = false;
    });
  }

  void _hasInitialized(bool val) {
    setState(() {
      _isLoading = val;
    });
  }

  Future<File?> cacheVideo() async {
    try {
      // Cache the video file
      var file = await DefaultCacheManager().getSingleFile(widget.url);
      return file;
    } catch (e) {
      // Handle any errors that occur during caching
      LoggerForApp.debug('Error caching video: $e');
      return null;
    }
  }

  Future<void> shareVideo() async {
    File? video = await cacheVideo();
    if (video != null) {
      // await Share.shareFiles([video.path ?? ""]);
    }
  }

  Future<File>? getImageFile() async {
    try {
      final fileInfo = widget.url.startsWith("http")
          ? await DefaultCacheManager().getSingleFile(widget.url)
          : File(widget.url);
      return fileInfo;
    } catch (err) {
      throw err.toString();
    }
  }

  Future<void> _initializeVideo() async {
    _hasInitialized(false);
    startLoading();
    try {
      final fileInfo = await getImageFile();
      _controller = VideoPlayerController.file(fileInfo!)
        ..initialize().then((_) {
          _controller?.pause();
          _controller?.setVolume(_soundVolume);
          _controller?.setLooping(false);
          _isPlaying = false;
        });
      _hasInitialized(_controller?.value.isInitialized ?? true);
      stopLoading();
    } catch (err) {
      LoggerForApp.debug("Error loading video: $err");
      _hasInitialized(false);
      stopLoading(); // Stop loading even if there's an error
    }
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying ? _controller?.pause() : _controller?.play();
      _isPlaying = !_isPlaying;
    });
    Future.delayed(const Duration(seconds: 2), () {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_isLoading) // Check if loading or not initialized
          const Align(
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              color: Colors.grey,
            ),
          )
        else if (_initalized)
          const Align(
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              color: Colors.grey,
            ),
          )
        else if (_controller == null)
          const Center()
        else
          SizedBox(
            height: height(context),
            width: width(context),
            child: VideoPlayer(_controller!),
          ),
        GestureDetector(
          onTap: _togglePlayPause,
          child: Container(
            color: Colors.transparent,
            height: height(context),
            width: width(context),
            alignment: Alignment.center,
            child: _isPlaying? 0.0.sbH: Icon(
            CupertinoIcons.play_fill, color: Colors.white,
            size: 40.sp,
          ),
          ),
        ),
      ],
    );
  }
}
