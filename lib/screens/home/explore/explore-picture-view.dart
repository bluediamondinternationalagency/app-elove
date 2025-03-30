import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/video_widget.dart';

import '../../../widget/inidicator.dart';

class ExplorePictureView extends StatefulWidget {
  final List<String> imageUrl;
  const ExplorePictureView({super.key, required this.imageUrl});

  @override
  State<ExplorePictureView> createState() => _ExplorePictureViewState();
}

class _ExplorePictureViewState extends State<ExplorePictureView> {
  int currentIndex = 0;

  onPageChange(int index){
    currentIndex = index;
    setState(() {});
  }

  bool isNetworkVideo(String media){
    return media.toLowerCase().endsWith(".mp4") || media.toLowerCase().endsWith(".mov");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            itemCount: widget.imageUrl.length,
            onPageChanged: onPageChange,
            itemBuilder: (_,i){
              return Hero(
                tag: widget.imageUrl[i],
                child: isNetworkVideo(widget.imageUrl[i])? VideoWidget(
                  url: widget.imageUrl[i],
                ):
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(
                          widget.imageUrl[i]
                      ),
                      fit: BoxFit.cover
                    )
                  ),
                ),
              );
            }
          ),
          Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              height: 150.sp,
              width: width(context),
              child: AppBar(
                  systemOverlayStyle: SystemUiOverlayStyle.light,
                leading: IconButton(
                  onPressed: navigationService.goBack,
                  icon: Icon(Platform.isAndroid? Icons.arrow_back: Icons.arrow_back_ios_new, size: 24.sp, color: Colors.white,),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: 16.sp.padB,
              child: Indicators(
                initial: widget.imageUrl.length,
                current: currentIndex,
                isVertical: false
              ),
            ),
          )
        ],
      ),
    );
  }
}
