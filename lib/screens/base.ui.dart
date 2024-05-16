import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import 'package:r4m/utils/widget_extensions.dart';

import '../data/cache/palette.dart';
import '../data/services/local/theme.service.dart';
import '../locator.dart';
import 'base.vm.dart';

class BaseView<T extends BaseViewModel> extends StatefulWidget {
  final bool notDefaultLoading;
  final Color? loaderColor;
  final Widget Function(
      BuildContext context, T model, ThemeModel theme, Widget? child)? builder;
  final Function(T)? onModelReady;
  final Function(T)? onMount;
  final Function(T)? onDisposeModel;

  const BaseView(
      {Key? key, this.builder, this.onModelReady, this.onDisposeModel, this.notDefaultLoading=false, this.onMount, this.loaderColor})
      : super(key: key);

  @override
  _BaseViewState<T> createState() => _BaseViewState<T>();
}

class _BaseViewState<T extends BaseViewModel> extends State<BaseView<T>> {

  String? currentLocale;
  T model = locator<T>();

  @override
  void initState() {

    currentLocale = model.localeService.language;
    if (widget.onModelReady != null) {
      widget.onModelReady!(model);
    }
    super.initState();
    if (widget.onMount != null) {
      widget.onMount!(model);
    }
  }




  @override
  void dispose() {
    if (widget.onDisposeModel != null) {
      widget.onDisposeModel!(model);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>(
        create: (_) => model,
        child: Consumer2<T, ThemeModel>(
          builder: (_, model, theme,  __) => Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: GestureDetector(
                        onTap: FocusManager.instance.primaryFocus?.unfocus,
                        child: widget.builder!.call(_, model, theme, __)
                    ),
                  ),
                ],
              ),
              model.isLoading && widget.notDefaultLoading==true?
              SmallLoader(color: widget.loaderColor,) : 0.0.sbH ,
            ],
            //widget.builder!,
          ),
        )
    );
  }
}

class SmallLoader extends StatelessWidget {
  final Color? color;
  const SmallLoader({
    super.key, this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
        alignment: Alignment.center,
        children: [
          const ModalBarrier(color: Colors.transparent),
          SpinKitRing(
            color: color ?? primaryColor,
            size: 70.sp,
          )
        ]);
  }
}
