import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PictureStackWidget extends StatelessWidget {
  final List<String> paidPeople;
  final double size;
  const PictureStackWidget({super.key, required this.paidPeople, required this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: List.generate(
            paidPeople.length,
                (index) => Container(
              height: size,
              width: size,
              margin: EdgeInsets.only(left: index * (size - (size/4))),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size),
                border: Border.all(color: CupertinoColors.white, width: 2.sp)
              ),
              child: ClipOval(
                child: Container(
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: CachedNetworkImageProvider(paidPeople[index])
                      )
                  ),
                ),
              ),
            )));
  }
}