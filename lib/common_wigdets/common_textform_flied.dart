// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:jacobf317_app/constants/app_colors.dart';
// import 'package:jacobf317_app/constants/text_font_style.dart';
// import 'package:jacobf317_app/helpers/ui_helpers.dart';

// class CommonTextFormField extends StatefulWidget {
//   final String label;
//   final FocusNode? focusNode;
//   final String hintText;
//   final bool obscureText;
//   final bool isPassword;
//   final TextEditingController? controller;
//   final Widget? suffixIcon;
//   final Widget? prefixIcon;
//   final TextInputType keyboardType;
//   final String? Function(String?)? validator;
//   final void Function(String)? onFieldSubmitted;
//   final int? maxLines;
//   final int? maxLength;
//   final bool readOnly;
//   final TextAlign textAlign;
//   final VoidCallback? onTap;
//   final bool showCursor;
//   final Function(String)? onChanged;

//   const CommonTextFormField({
//     super.key,
//     required this.label,
//     this.focusNode,
//     required this.hintText,
//     this.textAlign = TextAlign.start,
//     this.obscureText = false,
//     this.isPassword = false,
//     this.controller,
//     this.suffixIcon,
//     this.prefixIcon,
//     this.keyboardType = TextInputType.text,
//     this.validator,
//     this.onFieldSubmitted,
//     this.maxLines = 1,
//     this.maxLength,
//     this.readOnly = false,
//     this.onTap,
//     this.showCursor = true,
//     this.onChanged,
//   });

//   @override
//   State<CommonTextFormField> createState() => _CommonTextFormFieldState();
// }

// class _CommonTextFormFieldState extends State<CommonTextFormField> {
//   late bool _isObscured;

//   @override
//   void initState() {
//     super.initState();
//     _isObscured = widget.obscureText;
//   }

//   void _toggleVisibility() {
//     setState(() {
//       _isObscured = !_isObscured;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           widget.label,
//           style: TextFontStyle.textStylec24cRobotoW600.copyWith(
//             color: AppColors.c333333,
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//         UIHelper.verticalSpace(8.h),

//         TextFormField(
//           focusNode: widget.focusNode,
//           textAlign: widget.textAlign,
//           controller: widget.controller,
//           obscureText: widget.isPassword ? _isObscured : widget.obscureText,
//           keyboardType: widget.keyboardType,
//           validator: widget.validator,
//           onFieldSubmitted: widget.onFieldSubmitted,
//           maxLines: widget.maxLines,
//           maxLength: widget.maxLength,
//           readOnly: widget.readOnly,
//           onTap: widget.onTap,
//           showCursor: widget.showCursor,
//           onChanged: widget.onChanged,
//           decoration: InputDecoration(
//             hintText: widget.hintText,
//             hintStyle: TextFontStyle.textStylec24cRobotoW600.copyWith(
//               color: AppColors.cBEBEBE,
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w400,
//             ),
//             filled: true,
//             fillColor: AppColors.cFFFFFF,
//             contentPadding:
//                 EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: AppColors.cDFDFDF),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: AppColors.cDFDFDF),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: AppColors.c333333),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.red),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.red),
//             ),
//             prefixIcon: widget.prefixIcon,
//             suffixIcon: widget.suffixIcon ??
//                 (widget.isPassword
//                     ? IconButton(
//                         icon: Icon(
//                           _isObscured
//                               ? Icons.visibility_off
//                               : Icons.visibility,
//                           color: AppColors.c5D5D5D,
//                         ),
//                         onPressed: _toggleVisibility,
//                       )
//                     : null),
//           ),
//         ),
//       ],
//     );
//   }
// }
