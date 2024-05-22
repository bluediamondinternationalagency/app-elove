// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:r4m/localization/locales.dart';
// import 'package:r4m/utils/string-extensions.dart';
// import 'package:r4m/utils/widget_extensions.dart';
// import 'package:r4m/widget/apptexts.dart';
//
// import '../../../data/cache/palette.dart';
// import '../../../widget/app-button.dart';
// import '../../base.ui.dart';
// import 'login.vm.dart';
//
// class LoginPinScreen extends StatelessWidget {
//   final String? phoneNumber;
//   const LoginPinScreen({super.key, this.phoneNumber});
//
//   @override
//   Widget build(BuildContext context) {
//     return BaseView<LoginViewModel>(
//       builder: (_, model, theme, child)=> Scaffold(
//         appBar: AppBar(),
//         body: Padding(
//           padding: 16.sp.padA,
//           child: Form(
//             key: model.formKey,
//             child: Column(
//               children: [
//                 Expanded(
//                   child: ListView(
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           children: [
//                             TextSpan(
//                               text: LocaleData.welcomeUser.convertString(),
//                               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                                 fontSize: 25.sp,
//                                 fontWeight: FontWeight.w500
//                               ),
//                             ),
//                             TextSpan(
//                                 text: model.userService.user.name??"",
//                                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                                     fontSize: 25.sp,
//                                     fontWeight: FontWeight.w700,
//                                 ),
//                             ),
//                           ],
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       5.sp.sbH,
//                       AppText(
//                         LocaleData.enterPinToContinue.convertString(),
//                         color: Theme.of(context).disabledColor,
//                         size: 16.sp,
//                         align: TextAlign.center,
//                       ),
//                       30.sp.sbH,
//                       PinCodeTextField(
//                         length: 4,
//                         pastedTextStyle: TextStyle(fontSize: 15.sp, color: primaryColor),
//                         textStyle:  Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 25),
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         obscureText: model.obscure,
//                         readOnly: false,
//                         autoFocus: true,
//                         animationType: AnimationType.fade,
//                         keyboardType: TextInputType.number,
//                         pinTheme: PinTheme(
//                           shape: PinCodeFieldShape.box,
//                           borderRadius: BorderRadius.circular(5),
//                           fieldHeight: (width(context)-80)/6,
//                           fieldWidth: (width(context)-80)/6,
//                           inactiveFillColor: Colors.transparent,
//                           fieldOuterPadding: 10.0.padR,
//                           inactiveColor: Theme.of(context).disabledColor.withOpacity(0.3),
//                           selectedFillColor: Colors.transparent,
//                           selectedColor: successColor,
//                           activeColor: Colors.black,
//                           activeFillColor: Colors.transparent,
//                         ),
//                         animationDuration: const Duration(milliseconds: 300),
//                         backgroundColor: Colors.transparent,
//                         textInputAction: TextInputAction.next,
//                         inputFormatters: <TextInputFormatter>[
//                           FilteringTextInputFormatter.digitsOnly,
//                         ],
//                         controller: model.pinController,
//                         enableActiveFill: true,
//                         validator: (val){
//                           if(model.pinController.text.trim().isEmpty){
//                             return "";
//                           }else if(model.pinController.text.trim().length!=4){
//                             return  "";
//                           }
//                         },
//                         onChanged: model.onChange,
//                         appContext: context,
//                       ),
//                       20.sp.sbH,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           InkWell(
//                             onTap: model.changeObscure,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Icon(model.obscure
//                                     ? Iconsax.eye_slash
//                                     : Iconsax.eye, size: 25.sp,
//                                   color: Theme.of(context).hintColor,
//                                 ),
//                                 3.sp.sbW,
//                                 AppText(
//                                   LocaleData.showOrHide.convertString(),
//                                   color: Theme.of(context).hintColor,
//                                   weight: FontWeight.w500,
//                                 )
//                               ],
//                             ),
//                           )
//                         ],
//                       ),
//                       30.sp.sbH,
//                       InkWell(
//                         onTap: model.goToForgot,
//                         child: AppText(
//                           LocaleData.forgotPin.convertString(),
//                           align: TextAlign.center,
//                           color: orange,
//                           size: 13.5.sp,
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 AppButton(
//                   isLoading: model.isLoading,
//                   onTap: model.formKey.currentState?.validate()==true?(model.userService.isUserLoggedIn? (){}:()=> model.login(phoneNumber??"")): null,
//                   text: LocaleData.login.convertString(),
//                 ),
//                 16.sp.sbH,
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                         text: convertListString(LocaleData.not.convertString(), data: [model.userService.user.name??""]),
//                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp),
//                       ),
//                       TextSpan(
//                           text: LocaleData.switchAccount.convertString(),
//                           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                               fontSize: 13.sp,
//                               fontWeight: FontWeight.w400,
//                               color: orange
//                           ),
//                           recognizer: TapGestureRecognizer()
//                             ..onTap =(){}
//                       ),
//                     ],
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 16.sp.sbH,
//               ],
//             ),
//           ),
//         ),
//       )
//     );
//   }
// }
