
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import 'apptexts.dart';

class TextDetail extends StatelessWidget {
  final String title;
  final String body;
  const TextDetail({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 16.sp.padV,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(title, size: 16.sp, weight: FontWeight.w700,),
          7.sp.sbH,
          AppText(body),
        ],
      ),
    );
  }
}
