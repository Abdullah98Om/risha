import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:risha/core/utility/media_query.dart';

import '../../core/theme/app_color.dart';
import '../../core/utility/constant.dart';

class MyTextFieldWithTitle extends StatelessWidget {
  final String hintText, title, errorMessage;
  final IconData icon;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;

  final TextEditingController? textEditingController;
  final Function(String) validator;
  final Function(String) onChanged;
  final Function(String p1) onSubmitted;
  final bool secure, errorValid;
  final int? maxLength;

  const MyTextFieldWithTitle(
      {super.key,
      this.title = "",
      required this.validator,
      required this.hintText,
      required this.onChanged,
      required this.onSubmitted,
      required this.icon,
      this.secure = false,
      this.errorValid = false,
      this.errorMessage = "",
      this.suffixIcon,
      this.keyboardType = TextInputType.text,
      this.textEditingController,
      this.textInputAction = TextInputAction.next,
      this.maxLength});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != ""
            ? Text("$title :",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500))
            : const SizedBox.shrink(),
        title != "" ? SizedBox(height: 8.h) : const SizedBox.shrink(),
        TextFeildWidget(
          textEditingController: textEditingController,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          secure: secure,
          hintText: hintText,
          onSubmitted: onSubmitted,
          icon: icon,
          textInputAction: textInputAction,
          suffixIcon: suffixIcon,
          errorValid: errorValid,
          maxLength: maxLength,
        ),
        if (!errorValid) SizedBox(height: 8.h),
        if (!errorValid)
          SizedBox(
            width: appWidth(context),
            child: Text(errorMessage,
                textAlign: TextAlign.end,
                style: TextStyle(
                    color: Colors.red.withOpacity(0.8),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400)),
          ),
      ],
    );
  }
}

class TextFeildWidget extends StatefulWidget {
  const TextFeildWidget(
      {super.key,
      this.textEditingController,
      required this.keyboardType,
      required this.validator,
      required this.onChanged,
      required this.onSubmitted,
      required this.hintText,
      required this.icon,
      this.secure = false,
      this.suffixIcon,
      this.maxLength,
      required this.errorValid,
      required this.textInputAction});

  final TextEditingController? textEditingController;
  final TextInputType keyboardType;
  final Function(String p1) validator;
  final Function(String p1) onChanged;
  final Function(String p1) onSubmitted;
  final String hintText;
  final IconData icon;
  final Widget? suffixIcon;
  final bool secure, errorValid;
  final TextInputAction textInputAction;
  final int? maxLength;

  @override
  State<TextFeildWidget> createState() => _TextFeildWidgetState();
}

class _TextFeildWidgetState extends State<TextFeildWidget> {
  int currentLength = 0;

  @override
  void initState() {
    super.initState();
    if (widget.maxLength != null) {
      widget.textEditingController?.addListener(_updateLength);
    }
  }

  void _updateLength() {
    setState(() {
      currentLength = widget.textEditingController?.text.length ?? 0;
    });
  }

  @override
  void dispose() {
    widget.textEditingController?.removeListener(_updateLength);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          decoration: BoxDecoration(
              border: Border.all(
                color: !widget.errorValid
                    ? Colors.red.withOpacity(1)
                    : Colors.transparent,
              ),
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [productShadow]),
          child: TextFormField(
            controller: widget.textEditingController,
            maxLines: 1,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,

            style: const TextStyle(
                color: AppColor.primaryColor, fontWeight: FontWeight.bold),
            cursorColor: AppColor.color2,
            validator: (val) => widget.validator(val!),
            onChanged: (value) {
              widget.onChanged(value);
            },
            obscureText: widget.secure,
            onFieldSubmitted: (value) => widget.onSubmitted(value),
            // obscuringCharacter:"" ,
            maxLength: widget.maxLength,
            buildCounter: (context,
                {required int currentLength,
                required bool isFocused,
                required int? maxLength}) {
              return null; // نخفي العداد الافتراضي
            },
            decoration: InputDecoration(
                border: InputBorder.none,
                hintText: widget.hintText,
                prefixIcon: Icon(
                  widget.icon,
                  color: AppColor.primaryColor.withOpacity(0.3),
                ),
                suffixIcon: widget.suffixIcon,
                hintStyle: TextStyle(
                    color: AppColor.primaryColor.withOpacity(0.3),
                    fontSize: 14.sp)),
          ),
        ),
        if (widget.maxLength != null) SizedBox(height: 8.h),
        if (widget.maxLength != null && widget.textEditingController != null)
          SizedBox(
            width: appWidth(context),
            child: Text(
                "${widget.maxLength} / ${widget.textEditingController!.text.length}"
                    .toString(),
                textAlign: TextAlign.end,
                style: TextStyle(
                    color: AppColor.primaryColor.withOpacity(0.8),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400)),
          ),
      ],
    );
  }
}
