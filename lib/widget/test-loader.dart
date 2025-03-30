import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'app-card.dart';

class ContinuousProgressRing extends StatefulWidget {
  const ContinuousProgressRing({Key? key}) : super(key: key);

  @override
  State<ContinuousProgressRing> createState() => _ContinuousProgressRingState();
}

class _ContinuousProgressRingState extends State<ContinuousProgressRing>  {

  Stream<double> numberLoop({int duration = 3}) async* {
    int halfDuration = (duration * 10) ~/ 2;
    while (true) {
      // Increasing from 0.0 to 1.0
      for (int i = 0; i <= halfDuration; i++) {
        yield i / halfDuration;
        await Future.delayed(Duration(milliseconds: 1));
      }
      // Decreasing from 1.0 to 0.0
      for (int i = 0; i <= halfDuration; i++) {
        yield 1 - (i / halfDuration);
        await Future.delayed(Duration(milliseconds: 1));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final double width = constraints.maxWidth;
        return SizedBox(
          height: 6,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              AppCard(
                heights: 6,
                widths: width,
                color: primaryColor.withOpacity(0.3),
              ),
              StreamBuilder<double>(
                stream: numberLoop(duration: 100),
                builder: (context, snapshot) {
                  double data = snapshot.data??0;
                  return AppCard(
                    widths: width * data,
                    heights: 6.0,
                    color: primaryColor,
                  );
                }
              ),
            ],
          ),
        );
      },
    );
  }
}
