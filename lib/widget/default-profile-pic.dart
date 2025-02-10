import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../data/cache/app-images.dart';
import '../data/cache/palette.dart';
import '../data/model/user.model.dart';
import 'apptexts.dart';

class DefaultProfilePic extends StatelessWidget {
  final User? user;
  final double? size;
  final double? textSize;
  const DefaultProfilePic({
    super.key, required this.user, this.size, this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size?? 40,
      width: size?? 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: disablePrimaryColor,
        shape: BoxShape.circle,
        image: user == null? const DecorationImage(
            image: AssetImage(
                AppImages.appLogo
            )
        ): user?.basicDetails?.profileImage == null? null: DecorationImage(
          image: CachedNetworkImageProvider(
            user?.basicDetails?.profileImage??""
          )
        ),
      ),
      child: user == null? null: (user?.basicDetails?.uploads??[]).isEmpty?
      AppText(
        "${((user?.name??"").split(" ")[0])[0]}${((user?.name??"").split(" ")[1])[0]}",
        size: textSize?? 16, weight: FontWeight.w700,
        color: secondaryColor,
      ) :
      null,
    );
  }
}