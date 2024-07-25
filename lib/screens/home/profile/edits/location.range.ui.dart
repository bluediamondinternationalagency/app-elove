import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/validator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/text_field.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class LocationRangeScreen extends StatelessWidget {
  const LocationRangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.mapInit(),
      onDisposeModel: (m){m.mopController?.dispose();},
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.preferredAgeRange != null &&
            model.userService.user.basicDetails?.latitude != null &&
            model.userService.user.basicDetails?.preferredLocationRadius != null? InkWell(
              onTap: model.goToVisible,
              child: Padding(
                padding: 16.sp.padH,
                child: AppText(
                  LocaleData.skip.convertString(), color: primaryColor,
                ),
              ),
            ): 0.0.sbH
          ],
        ),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.whoWouldYouLikeToSee.convertString(),
                size: 16.sp,
                weight: FontWeight.w600,
              ),
              30.sp.sbH,
              Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RangeSliderWidget(
                              min: 18,
                              max: 100,
                              lowerValue: model.currentLowerValue,
                              upperValue: model.currentUpperValue,
                              onChanged: model.onRangeChanged,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText("Maximum distance", size: 12.sp, weight: FontWeight.w600),
                                    AppText("Anywhere", size: 12.sp, weight: FontWeight.w600,),
                                  ],
                                ),
                                Slider(
                                  min: 100.0,
                                  max: 50000.0,
                                  activeColor: primaryColor,
                                  inactiveColor: textFieldBorderColor.withOpacity(0.4),
                                  thumbColor: textFieldBorderColor,
                                  value: model.radius,
                                  onChanged: model.changeRadius,
                                  label: '${model.radius.round()} meters',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      16.sp.sbH,
                      Expanded(
                        flex: 5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.sp),
                          child: SizedBox(
                            width: width(context),
                            child: model.position == null
                                ? const Center(child: SmallLoader())
                                : GoogleMap(
                                  onMapCreated: model.onMapControllerChange,
                                  // onTap: ,
                                  initialCameraPosition: CameraPosition(
                                    target: model.center?? LatLng(
                                      model.position?.latitude ?? 0.0, // Default to 0.0 if null
                                      model.position?.longitude ?? 0.0, // Default to 0.0 if null
                                    ),
                                    zoom: 14,
                                  ),
                                  markers: {
                                    if (model.position != null) // Only add marker if position is available
                                      Marker(
                                        markerId: const MarkerId('currentLocation'),
                                        position: LatLng(
                                          model.position!.latitude,
                                          model.position!.longitude,
                                        ),
                                      ),
                                  },
                                  circles: {
                                    if (model.position != null) // Only add circle if position is available
                                      Circle(
                                        circleId: const CircleId('radius'),
                                        center: model.center?? LatLng(
                                          model.position?.latitude ?? 0.0, // Default to 0.0 if null
                                          model.position?.longitude ?? 0.0, // Default to 0.0 if null
                                        ),
                                        radius: model.radius,
                                        fillColor: Colors.blue.withOpacity(0.3),
                                        strokeColor: Colors.blue,
                                        strokeWidth: 1,
                                      ),
                                  },
                                ),
                          ),
                        ),
                      )
                    ],
                  )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.center == null ? null: model.submitRange,
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}


class RangeSliderWidget extends StatefulWidget {
  final double min;
  final double max;
  final double lowerValue;
  final double upperValue;
  final String? text;
  final Function(double, double) onChanged;

  RangeSliderWidget({
    required this.min,
    required this.max,
    required this.lowerValue,
    required this.upperValue,
    required this.onChanged, this.text,
  });

  @override
  _RangeSliderWidgetState createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  late double _lowerValue;
  late double _upperValue;

  @override
  void initState() {
    super.initState();
    _lowerValue = widget.lowerValue;
    _upperValue = widget.upperValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: 16.sp.padH,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText("${widget.text != null? "": "Age: "}${_lowerValue.round()}${widget.text??""}", size: 12.sp, weight: FontWeight.w600),
              AppText("To: ${_upperValue.round()}", size: 12.sp, weight: FontWeight.w600,),
            ],
          ),
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4.0,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16.0),
            minThumbSeparation: 2.0,
            thumbColor: textFieldBorderColor, // Change the thumb color here
            activeTrackColor: primaryColor, // Optional: Change the active track color
            inactiveTrackColor: textFieldBorderColor.withOpacity(0.4), // Optional: Change the inactive track color
            overlayColor: Colors.red.withOpacity(0.2),
          ),
          child: RangeSlider(
            min: widget.min,
            max: widget.max,
            values: RangeValues(_lowerValue, _upperValue),
            onChanged: (RangeValues values) {
              setState(() {
                _lowerValue = values.start;
                _upperValue = values.end;
              });
              widget.onChanged(_lowerValue, _upperValue);
            },
            inactiveColor: textFieldBorderColor.withOpacity(0.4),
            labels: RangeLabels(
              '${_lowerValue.round()} meters',
              '${_upperValue.round()} meters',
            ),
          ),
        ),
      ],
    );
  }
}
