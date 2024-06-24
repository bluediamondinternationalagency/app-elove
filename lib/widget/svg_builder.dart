import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

SvgPicture buildSvgPicture({required String image, required double size, Color? color}) => SvgPicture.asset(image, height: size, width: size,);
Image buildPicture({required String image, required double size, Color? color}) => Image.asset(image, height: size, width: size,);