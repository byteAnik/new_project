// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';

// import 'common_wigdets/custom_image_view.dart';
// import 'constants/app_assets/assets_icons.dart';
// import 'constants/app_colors.dart';
// import 'helpers/ui_helpers.dart';

// class NotificationsSettingsScreen extends StatefulWidget {
//   const NotificationsSettingsScreen({super.key});

//   @override
//   State<NotificationsSettingsScreen> createState() => _NotificationsSettingsScreenState();
// }

// class _NotificationsSettingsScreenState extends State<NotificationsSettingsScreen> {
//   bool isBack = (Get.arguments as bool?) ?? false;

//   int _selectedRenewalDays = 2;
//   int _selectedCancellationDays = 2;

//   bool _appNotifications = true;
//   bool _textNotifications = true;
//   bool _emailNotifications = true;
//   bool _renewalToggle = true;
//   bool _cancellationToggle = true;

//   void _showDaysSelectionPopup({
//     required String title,
//     required int selectedDays,
//     required Function(int) onSelected,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (BuildContext context) {
//         return Container(
//           height: 250.h, // Adjust height to fit options pixel-perfect
//           decoration: const BoxDecoration(
//             color: Color(0xff0A0A10),
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Column(
//             children: [
//               UIHelper.verticalSpace(20.h),
//               Container(
//                 width: 40.w,
//                 height: 4.h,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF0461D3),
//                   borderRadius: BorderRadius.circular(2.r),
//                 ),
//               ),
//               UIHelper.verticalSpace(20.h),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w),
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16.sp,
//                     fontFamily: 'Inter',
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               UIHelper.verticalSpace(20.h),
//               Expanded(
//                 child: ListView(
//                   padding: EdgeInsets.symmetric(horizontal: 16.w),
//                   children: [1, 2, 3, 7].map((days) {
//                     String dayText = days == 1 ? 'day' : 'days';
//                     String optionText = '$days $dayText before ${title.toLowerCase()}';
//                     return Padding(
//                       padding: EdgeInsets.symmetric(vertical: 8.h),
//                       child: GestureDetector(
//                         onTap: () {
//                           onSelected(days);
//                           Navigator.pop(context);
//                         },
//                         child: Row(
//                           children: [
//                             Container(
//                               width: 20.w,
//                               height: 20.h,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: selectedDays == days ? const Color(0xFF0461D3) : Colors.transparent,
//                                 border: Border.all(
//                                   color: selectedDays == days ? Colors.transparent : AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                               ),
//                               child: selectedDays == days
//                                   ? Icon(Icons.check, size: 14.sp, color: Colors.white)
//                                   : null,
//                             ),
//                             UIHelper.horizontalSpace(12.w),
//                             Expanded(
//                               child: Text(
//                                 optionText,
//                                 style: TextStyle(
//                                   color: const Color(0xFFF7F5FF),
//                                   fontSize: 13.sp,
//                                   fontFamily: 'Montserrat Regular',
//                                   fontWeight: FontWeight.w600,
//                                   height: 1.50,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//               UIHelper.verticalSpace(20.h),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildToggle({required bool value, required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: SizedBox(
//         width: 50,
//         height: 22,
//         child: Stack(
//           children: [
//             Positioned(
//               left: 0,
//               top: 0,
//               child: Container(
//                 width: 50,
//                 height: 22,
//                 decoration: ShapeDecoration(
//                   color: value ? const Color(0xFF0461D3) : const Color(0xFF333333),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               left: value ? 32 : 4,
//               top: 4,
//               child: Container(
//                 width: 14,
//                 height: 14,
//                 decoration: ShapeDecoration(
//                   color: Colors.white,
//                   shape: OvalBorder(),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xff120F12),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Column(
//           children: [
//             UIHelper.verticalSpace(50.h),

//             /// Header
//             SizedBox(
//               height: 50,
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.of(context).pushNamed("");
//                       },
//                       child: CustomImageView(
//                         imagePath: AssetsIcons.backButton,
//                         height: 20.h,
//                         width: 20.w,
//                         radius: BorderRadius.circular(50.r),
//                         fit: BoxFit.fill,
//                       ),
//                     ),
//                   ),
//                   Text(
//                     'Notifications Settings',
//                     style: TextStyle(
//                       color: const Color(0xFFF7F5FF),
//                       fontSize: 14.sp,
//                       fontFamily: 'Montserrat',
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             /// Scroll Start part
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     UIHelper.verticalSpace(8.h),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xff0A0A10),
//                         border: Border.all(
//                           color: AppColors.allPrimaryColor,
//                           width: 1,
//                         ),
//                         borderRadius: BorderRadius.circular(8.r),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Push Notifications',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 15.sp,
//                                 fontFamily: 'Inter',
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             UIHelper.verticalSpace(2.h),
//                             Text(
//                               'Get renewal reminders',
//                               style: TextStyle(
//                                 color: const Color(0xFFF7F5FF),
//                                 fontSize: 12.sp,
//                                 fontWeight: FontWeight.w500,
//                                 height: 1.60,
//                               ),
//                             ),
//                             UIHelper.verticalSpace(12.h),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(16.r),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         'App Notifications',
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 13.sp,
//                                           fontFamily: 'Montserrat Regular',
//                                           fontWeight: FontWeight.w600,
//                                           height: 1.50,
//                                         ),
//                                       ),
//                                     ),
//                                     _buildToggle(
//                                       value: _appNotifications,
//                                       onTap: () => setState(() => _appNotifications = !_appNotifications),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             UIHelper.verticalSpace(12.h),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(16.r),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         'Text notifications (Paid Only)',
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 13.sp,
//                                           fontFamily: 'Montserrat Regular',
//                                           fontWeight: FontWeight.w600,
//                                           height: 1.50,
//                                         ),
//                                       ),
//                                     ),
//                                     _buildToggle(
//                                       value: _textNotifications,
//                                       onTap: () => setState(() => _textNotifications = !_textNotifications),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             UIHelper.verticalSpace(12.h),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(16.r),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         'Email notifications (Paid Only)',
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 13.sp,
//                                           fontFamily: 'Montserrat Regular',
//                                           fontWeight: FontWeight.w600,
//                                           height: 1.50,
//                                         ),
//                                       ),
//                                     ),
//                                     _buildToggle(
//                                       value: _emailNotifications,
//                                       onTap: () => setState(() => _emailNotifications = !_emailNotifications),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             UIHelper.verticalSpace(12.h),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(16.r),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Padding(
//                                         padding: EdgeInsets.only(right: 4.w),
//                                         child: Text(
//                                           'Notify me $_selectedRenewalDays day${_selectedRenewalDays > 1 ? 's' : ''}\nbefore renewal dates',
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 13.sp,
//                                             fontFamily: 'Montserrat Regular',
//                                             fontWeight: FontWeight.w600,
//                                             height: 1.50,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     Row(
//                                       children: [
//                                         GestureDetector(
//                                           onTap: () => _showDaysSelectionPopup(
//                                             title: 'Renewal Dates',
//                                             selectedDays: _selectedRenewalDays,
//                                             onSelected: (days) => setState(() => _selectedRenewalDays = days),
//                                           ),
//                                           child: Icon(Icons.keyboard_arrow_down, color: Colors.white),
//                                         ),
//                                         UIHelper.horizontalSpace(6.w),
//                                         _buildToggle(
//                                           value: _renewalToggle,
//                                           onTap: () => setState(() => _renewalToggle = !_renewalToggle),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             UIHelper.verticalSpace(12.h),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: AppColors.allPrimaryColor,
//                                   width: 1,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.r),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(16.r),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Padding(
//                                         padding: EdgeInsets.only(right: 4.w),
//                                         child: Text(
//                                           'Notify me $_selectedCancellationDays day${_selectedCancellationDays > 1 ? 's' : ''}\nbefore cancellation date',
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 13.sp,
//                                             fontFamily: 'Montserrat Regular',
//                                             fontWeight: FontWeight.w600,
//                                             height: 1.50,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     Row(
//                                       children: [
//                                         GestureDetector(
//                                           onTap: () => _showDaysSelectionPopup(
//                                             title: 'Cancellation Date',
//                                             selectedDays: _selectedCancellationDays,
//                                             onSelected: (days) => setState(() => _selectedCancellationDays = days),
//                                           ),
//                                           child: Icon(Icons.keyboard_arrow_down, color: Colors.white),
//                                         ),
//                                         UIHelper.horizontalSpace(6.w),
//                                         _buildToggle(
//                                           value: _cancellationToggle,
//                                           onTap: () => setState(() => _cancellationToggle = !_cancellationToggle),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     UIHelper.verticalSpace(32.h),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }