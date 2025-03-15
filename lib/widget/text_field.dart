import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import '../data/cache/palette.dart';
import 'apptexts.dart';

class AppTextField extends StatefulWidget {
  final double? radius;
  final double? borderWidth;
  final double spacing;
  final String? Function(String?)? validator;
  final Iterable<String>? autofillHints;
  final Function()? onEditingComplete;
  final Function()? onTap;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onChanged;
  final AutovalidateMode? autovalidateMode;
  final int? maxLines;
  final int? maxLength;
  final bool readOnly;
  final bool? enabled;
  final bool isPassword;
  final bool underline;
  final bool showValidation;
  final TextInputAction? textInputAction;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final String? hintText;
  final String? hint;
  final String? labelText;
  final Widget? errorWidget;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final Widget? label;
  final Color? fillColor;
  final Color? hintColor;
  final EdgeInsetsGeometry? contentPadding;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    this.radius,
    this.borderWidth,
    this.validator,
    this.autofillHints,
    this.onEditingComplete,
    this.onTap,
    this.onFieldSubmitted,
    this.onChanged,
    this.autovalidateMode,
    this.maxLines,
    this.maxLength,
    this.readOnly = false,
    this.enabled,
    this.isPassword = false,
    this.showValidation = true,
    this.underline = false,
    this.textInputAction,
    this.controller,
    this.inputFormatters,
    this.hintText,
    this.labelText,
    this.errorWidget,
    this.prefixIcon,
    this.suffixIcon,
    this.label,
    this.contentPadding,
    this.keyboardType,
    this.fillColor, this.hint, this.hintColor, this.spacing = 20, this.suffix
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final FocusNode _focusNode = FocusNode();
  String? _validationError;
  bool isVisible = false;
  Color borderColor = textFieldBorderColor;

  @override
  void initState() {
    _focusNode.addListener(_onFocusChange);
    isVisible = false;
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      if (_focusNode.hasFocus) {
        borderColor = _validationError == null ? successColor : primaryColor;
      } else {
        borderColor = textFieldBorderColor;
      }
    });
  }

  String? _validate(String? value) {
    if (widget.validator != null) {
      _validationError = widget.validator!(value);
    }
    return _validationError;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.hint != null
            ? Column(
          children: [
            AppText(
              widget.hint ?? "",
              color : const Color(0xFF3B3434),
              // isBold: true,
              align: TextAlign.start,
              weight: FontWeight.w400,
            ),
            widget.spacing.sp.sbH,
          ],
        )
            : 0.0.sbH,
        Container(
          decoration: !widget.underline
              ? BoxDecoration(
            border: Border.all(width: widget.borderWidth ?? 1.sp, color: borderColor),
            borderRadius: BorderRadius.circular(widget.radius ?? 12.sp),
          )
              : BoxDecoration(
            border: Border(
              bottom: BorderSide(width: widget.borderWidth ?? 1.sp, color: borderColor),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius ?? 12.sp),
            child: TextFormField(
              focusNode: _focusNode,
              textAlign: TextAlign.start,
              validator: _validate, // Use private validation method
              autofillHints: widget.autofillHints,
              onEditingComplete: widget.onEditingComplete,
              autovalidateMode: widget.autovalidateMode,
              onFieldSubmitted: widget.onFieldSubmitted,
              maxLines: widget.maxLines,
              maxLength: widget.maxLength,
              onChanged: (value) {
                setState(() {
                  _validationError = _validate(value);
                });
                _onFocusChange();
                widget.onChanged?.call(value);
              },
              onTap: widget.onTap,
              readOnly: widget.readOnly,
              enabled: widget.enabled ?? true,
              obscureText: widget.isPassword ? !isVisible : false,
              textInputAction: widget.textInputAction ?? TextInputAction.next,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
              controller: widget.controller,
              inputFormatters: widget.inputFormatters,
              decoration: InputDecoration(
                filled: true,
                counter: null,
                counterText: "",
                hintText: widget.hintText,
                enabled: widget.enabled ?? true,
                fillColor: widget.enabled == false
                    ? Theme.of(context).disabledColor
                    : (widget.fillColor ?? Colors.transparent),
                prefixIcon: widget.prefixIcon,
                suffixIcon: widget.suffixIcon ??
                    (widget.isPassword
                        ? IconButton(
                        onPressed: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        icon: widget.suffixIcon ??
                            Icon(
                              isVisible ? Iconsax.eye_slash : Iconsax.eye,
                              size: 20,
                              color: Theme.of(context).unselectedWidgetColor,
                            ))
                        : widget.suffixIcon),
                label: widget.label,
                suffix: widget.suffix,
                labelText: widget.labelText,
                labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textFieldBorderColor),
                hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15.sp, color: widget.hintColor),
                helperStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp),
                isDense: true,
                contentPadding:
                widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.sp, vertical: 10.sp),
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorStyle: TextStyle(fontSize: 0.sp)
              ),
              keyboardType: widget.keyboardType,
            ),
          ),
        ),
        if (widget.showValidation && _validationError != null) ...[
          SizedBox(height: 5.sp),
          Row(
            children: [
              AppText(_validationError ?? "", size: 13.sp, color: primaryColor)
            ],
          )
        ],
      ],
    );
  }
}



class CustomPhoneNumberInput extends StatefulWidget {
  final Function? onSubmit;
  final double? textSize;
  final double? borderWidth;
  final double? radius;
  final Color? hintColor;
  final EdgeInsetsGeometry? contentPadding;
  final String? Function(String?)? validator;
  final Function(PhoneNumber)? onSaved;
  final Function(PhoneNumber)? onInputChanged;
  String? isoCode;
  final String? hint;
  final String? labelText;
  final bool enabled;
  final TextEditingController? controller;

  CustomPhoneNumberInput(
      {super.key,
        this.onSubmit,
        this.onSaved,
        this.isoCode,
        this.onInputChanged,
        this.controller,
        this.hint = "Phone Number",
        this.textSize,
        this.hintColor,
        this.validator,
        this.enabled = true,
        this.borderWidth,
        this.radius,
        this.contentPadding,
        this.labelText
      });

  @override
  State<CustomPhoneNumberInput> createState() => _CustomPhoneNumberInputState();
}

class _CustomPhoneNumberInputState extends State<CustomPhoneNumberInput> {

  final FocusNode _focusNode = FocusNode();
  String? _validationError;
  bool isVisible = false;
  Color borderColor = textFieldBorderColor;

  @override
  void initState() {
    _focusNode.addListener(_onFocusChange);
    isVisible = false;
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      if (_focusNode.hasFocus) {
        borderColor = _validationError == null ? successColor : primaryColor;
      } else {
        borderColor = textFieldBorderColor;
      }
    });
  }

  String? _validate(String? value) {
    if (widget.validator != null) {
      _validationError = widget.validator!(value);
    }
    return _validationError;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              padding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.sp, vertical: 5.sp),
              decoration: BoxDecoration(
                border: Border.all(width: widget.borderWidth ?? 1.sp, color: borderColor),
                borderRadius: BorderRadius.circular(widget.radius ?? 12.sp),
              ),
              child: InternationalPhoneNumberInput(
                focusNode: _focusNode,
                textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                onInputChanged: (PhoneNumber number) {
                  setState(() {
                    _validationError = _validate(number.phoneNumber);
                  });
                  _onFocusChange();
                  widget.onInputChanged!(number);
                },
                spaceBetweenSelectorAndTextField: 0.0,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                  decimal: true,
                ),
                initialValue: PhoneNumber(
                  isoCode: 'NG', // Set the default country using its ISO code (e.g., 'US' for United States)
                ),
                isEnabled: widget.enabled,
                inputBorder: OutlineInputBorder(borderSide:
                BorderSide(color:primaryColor, width: 3),
                    borderRadius: BorderRadius.circular(8)),
                inputDecoration: InputDecoration(
                    isDense: true,
                    // contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.sp, vertical: 5.sp),
                    labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textFieldBorderColor),
                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15.sp),
                    helperStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                    // border: InputBorder.none,
                    hintText: widget.hint!,
                    filled: true,
                    labelText: widget.labelText,
                    errorStyle: TextStyle(fontSize: 0.sp),
                    fillColor:widget.enabled? Colors.transparent: Colors.grey.withOpacity(0.3),
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    contentPadding: 0.0.padA,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none
                ),
                textFieldController: widget.controller,
                // initialValue: PhoneNumber(isoCode: isoCode!),
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.DIALOG,
                ),
                ignoreBlank: true,
                selectorTextStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                autoValidateMode: AutovalidateMode.disabled,
                onSaved: (PhoneNumber number) => {widget.onSaved!(number)},
                onSubmit: () => widget.onSubmit!(),
                validator: widget.validator,
              ),
            ),
            _validationError == null? 0.0.sbH: 5.sp.sbH,
            _validationError == null? 0.0.sbH:
            Row(
              children: [
                AppText(_validationError??"", size: 13.sp, color: primaryColor,)
              ],
            )
          ],
        ),
      ],
    );
  }
}

class NewDropDownSelect extends StatelessWidget {
  final String? hintText;
  final String? hint;
  final double? heights;
  final double? textSize;
  final Color? hintColor;
  final Widget? prefix;
  final String? value;
  final List<String>? items;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String? value)? onChanged;
  const NewDropDownSelect({Key? key,
    this.hintText,
    this.hint,
    this.value,
    this.items,
    this.onChanged, this.validator, this.inputFormatters, this.heights, this.textSize, this.hintColor, this.prefix})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        hintText != null
            ? Column(
          children: [
            AppText(
              hintText ?? "",
              size: textSize ?? 13.5.sp,
              color :hintColor ?? Theme.of(context).textTheme.bodyMedium?.color,
              // isBold: true,
              align: TextAlign.start,
              weight: FontWeight.w500,
            ),
            20.0.sbH,
          ],
        )
            : 0.0.sbH,
        Container(
          alignment: Alignment.centerLeft,
          child: DropdownButtonFormField(
            borderRadius: BorderRadius.circular(12),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
            icon: const Icon(Icons.keyboard_arrow_down),
            value: value,
            items: items
                ?.map((e) => DropdownMenuItem(
              value: e,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      e,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                    ),
                  ),
                ],
              ),
            ))
                .toList(),
            onChanged: onChanged,
            isExpanded: true,
            dropdownColor: Theme.of(context).colorScheme.secondary,
            validator: validator,
            decoration: InputDecoration(
              errorMaxLines: 3,
              border: InputBorder.none,
              isDense: true,
              hintText: hint,
              prefix: prefix,
              hintStyle: TextStyle(color: Theme.of(context).disabledColor),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding:EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color:successColor, width: 1.sp),
                  borderRadius: BorderRadius.circular(8)),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 0.8, color: textFieldBorderColor),
                  borderRadius: BorderRadius.circular(8)),
              errorBorder:OutlineInputBorder(
                  borderSide: BorderSide(width: 2, color: errorColor),
                  borderRadius: BorderRadius.circular(8)),
              errorStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              focusedErrorBorder:OutlineInputBorder(
                  borderSide: BorderSide(width: 2, color :primaryColor,),
                  borderRadius: BorderRadius.circular(8)),
              disabledBorder: OutlineInputBorder(
                  borderSide:
                  const BorderSide(color: Colors.transparent, width: 0.8),
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
        )
      ],
    );
  }
}

class TextArea extends StatelessWidget {
  final List<TextInputFormatter>? inputFormatters;
  final AutovalidateMode? autovalidateMode;
  final TextAlign? textAlign;
  final TextInputType? keyBoardType;
  final String? Function(String? val)? validationCallback;
  final void Function()? onEdittingComplete;
  final String? formError;
  final String label;
  final String? hintText;
  final FocusNode? focusnode;
  final TextEditingController? controller;
  final String? message;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool? obscureText;
  final Function()? clearForm;
  final Function()? onTap;
  final Function(String)? onChanged;
  final int? maxLength;
  final bool? enabled;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final EdgeInsetsGeometry? contentPadding;
  final bool? show;
  final bool noBoarder;
  final bool autoFocus;
  final Color? fillColor;
  final Color? hintColor;
  final bool? showCursor;
  final bool readOnly;
  final Widget? labelRightItem;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final int? minLines;
  final int? maxLines;

  const TextArea({super.key,
    this.autovalidateMode,
    this.inputFormatters,
    this.textAlign,
    this.keyBoardType,
    this.onEdittingComplete,
    this.validationCallback,
    this.message,
    this.hintText,
    this.label="",
    this.formError,
    this.focusnode,
    this.controller,
    this.clearForm,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText,
    this.onChanged,
    this.onTap,
    this.maxLength,
    this.minLines,
    this.maxLines,
    this.enabled = true,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.fillColor,
    this.hintColor,
    this.showCursor,
    this.readOnly = false,
    this.labelRightItem,
    this.labelStyle, this.show,
    this.noBoarder = false,
    this.autoFocus = false,
    this.contentPadding, this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        label.isEmpty || label==""?0.0.sbH:AppText(
          label,
          size: 14,
          align: TextAlign.start,
        ),
        label.isEmpty || label==""?0.0.sbH:8.0.sbH,
        TextFormField(
          showCursor: showCursor,
          readOnly: readOnly,
          maxLength: 1000,
          enabled: enabled,
          onTap: onTap,
          minLines: minLines,
          validator: validationCallback,
          maxLines: maxLines,
          autofocus: autoFocus,
          focusNode: focusnode,
          style: style?? Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
          controller: controller,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            // fillColor: show==null?Theme.of(context).dividerColor.withOpacity(0.07):Colors.transparent,
            counterText: '',
            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15.sp, color: hintColor),
            isDense: true,
            contentPadding: contentPadding,
            hintText: hintText,
            errorText: formError,
            focusedBorder: noBoarder? InputBorder.none: OutlineInputBorder(
                borderSide:
                BorderSide(color: successColor, width: 0.8),
                borderRadius: BorderRadius.circular(8)),
            enabledBorder: noBoarder? InputBorder.none:  OutlineInputBorder(
                borderSide: BorderSide(width: 0.8, color: Theme.of(context).disabledColor.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(8)),
            errorBorder: noBoarder? InputBorder.none:  OutlineInputBorder(
                borderSide: BorderSide(color:  appBorderColor, width: 0.8),
                borderRadius: BorderRadius.circular(8)),
            errorStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            focusedErrorBorder: noBoarder? InputBorder.none:  OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor),
            ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            filled: true,
          ),
          textAlign: textAlign ?? TextAlign.start,
          inputFormatters: inputFormatters,
          keyboardType: keyBoardType,
          onChanged: onChanged,
          onEditingComplete: onEdittingComplete,
          obscureText: obscureText ?? false,
        ),
      ],
    );
  }
}

class AdvanceDropDown extends StatelessWidget {
  final String? value;
  final List<String>? items;
  final String? Function(String?)? validator;
  final Function(String? value)? onChanged;
  const AdvanceDropDown({
    super.key,
    this.value,
    this.items,
    this.validator,
    this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: Theme.of(context).primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            "Advance Profile",
            color: Colors.white,
            size: 12.sp,
            weight: FontWeight.w400,
          ),
          15.sp.sbH,
          DropdownButtonFormField<String?>(
            padding: 0.0.padH,
            borderRadius: BorderRadius.circular(12),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, color: Colors.white),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white), // Set the icon color to white
            value: value,
            items: items
                ?.map((e) => DropdownMenuItem(
              value: e,
              child: AppCard(
                margin: 4.sp.padV,
                padding: 12.sp.padA,
                bordered: true,
                borderWidth: value == e? 1.sp : 0.4.sp,
                borderColor: value == e? Theme.of(context).iconTheme.color : Theme.of(context).colorScheme.onPrimary,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        e,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: false,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 15.sp,)
                  ],
                ),
              ),
            ))
                .toList(),
            selectedItemBuilder: (BuildContext context) {
              return items?.map<Widget>((String item) {
                return Text(
                  item,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, color: Colors.white),
                );
              }).toList() ?? [];
            },
            onChanged: onChanged,
            isExpanded: true,
            dropdownColor: Theme.of(context).scaffoldBackgroundColor,
            validator: validator,
            decoration: InputDecoration(
              iconColor: Colors.white,
              suffixIconColor: Colors.white,
              errorMaxLines: 3,
              border: InputBorder.none,
              helperStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15.sp, color: Colors.white60),
              isDense: true,
              hintText: "Select Option",
              hintStyle: TextStyle(color: Theme.of(context).disabledColor),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: EdgeInsets.symmetric(horizontal: 0.sp, vertical: 10.sp),
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
            ),
          )
        ],
      ),
    );
  }
}
