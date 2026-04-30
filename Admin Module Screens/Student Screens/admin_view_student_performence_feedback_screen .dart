// ignore_for_file: sort_child_properties_last, prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Constants/app_defaults.dart';
// import 'package:northgateapp/Constants/app_icons.dart';
// import 'package:northgateapp/Constants/asset_constants.dart';
// import 'package:northgateapp/Constants/string_constants.dart';
// import 'package:northgateapp/Helper/size_config.dart';

// import 'package:northgateapp/widgets/custom_text.dart';

import '../../../Constants/app_colors.dart';
import '../../../Constants/app_defaults.dart';
import '../../../Constants/app_icons.dart';
import '../../../Constants/asset_constants.dart';
import '../../../Constants/string_constants.dart';
import '../../../Helper/size_config.dart';
import '../../../widgets/custom_text.dart';
import '../../Mentor Module Screens/Mentor Alert Dialog/mentor_alert_dialog.dart';
import '../../Mentor Module Screens/mentor_dashboard_screen.dart';

// import '../Helper/size_config.dart';
// import '../alert_dialogboxes/alert_dialogbox.dart';
// import '../widgets/custom_text.dart';
// import 'calendar.dart';
// import 'dashboard_screen.dart';

// Recent Changing code from webview and  mobileview to oneview as web web and mobileview code is in notepad

// class AdminViewStudentPerformenceFeedbackScreen extends StatefulWidget {
//   const AdminViewStudentPerformenceFeedbackScreen({
//     super.key,
//   });

//   @override
//   State<AdminViewStudentPerformenceFeedbackScreen> createState() =>
//       _AdminViewStudentPerformenceFeedbackScreenState();
// }

// class _AdminViewStudentPerformenceFeedbackScreenState
//     extends State<AdminViewStudentPerformenceFeedbackScreen> {
//   final TextEditingController _textEditingController = TextEditingController();
//   String _noteText =
//       'Student is very sensitive to loud Sound, using movie reference can improve his ability to innovate his learning process';
//   bool _isEditing = false;

//   @override
//   void initState() {
//     super.initState();
//     _textEditingController.text = _noteText;
//   }

//   void _toggleEditing() {
//     setState(() {
//       if (_isEditing) {
//         _noteText = _textEditingController.text;
//       }
//       _isEditing = !_isEditing;
//     });
//   }

//   void _saveText() {
//     setState(() {
//       _noteText = _textEditingController.text;
//       _isEditing = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(
//       drawer: drawerWidget(
//         screen: StringConstants.mentorProfileScreen,
//       ),
//       body: LayoutBuilder(builder: (context, constraints) {
//         return Row(
//           children: [
//             // Main content and right side containers
//             Expanded(
//               flex: 9,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     vertical: SizeConfig.blockSizeHorizontal! * 0.2),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Expanded(
//                             flex: 3,
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   margin: EdgeInsets.symmetric(
//                                       vertical:
//                                           SizeConfig.blockSizeVertical! * 3,
//                                       horizontal:
//                                           SizeConfig.blockSizeHorizontal! * 2),
//                                   child: Align(
//                                     alignment: Alignment.bottomLeft,
//                                     child: CustomText(
//                                       text: 'Student Performance Feedback',
//                                       size:
//                                           SizeConfig.blockSizeHorizontal! * 1.7,
//                                       color: AppColors.grey,
//                                       weight: FontWeight.w700,
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal:
//                                           SizeConfig.blockSizeHorizontal! * 1.2,
//                                       vertical:
//                                           SizeConfig.blockSizeVertical! * 2),
//                                   //  height: SizeConfig.blockSizeVertical! * 25,
//                                   width: SizeConfig.blockSizeHorizontal! * 22,
//                                   child: Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceEvenly,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           CustomText(
//                                             text: 'Student : ',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.3,
//                                             weight: FontWeight.w400,
//                                             color: AppColors.blackcolors,
//                                           ),
//                                           CustomText(
//                                             text: 'Performence feedback',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.3,
//                                             weight: FontWeight.w400,
//                                             color: AppColors.blackcolors,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! * 1,
//                                       ),
//                                       CupertinoButton(
//                                         padding: EdgeInsets.all(0),
//                                         child: CustomText(
//                                           text: 'Ongoing courses (02)',
//                                           size:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.3,
//                                           weight: FontWeight.w400,
//                                           color: AppColors.blackcolors,
//                                         ),
//                                         onPressed: () {},
//                                       ),
// //                       SizedBox(height: SizeConfig.blockSizeHorizontal!*1,),
// //                        CupertinoButton(
// //   padding: EdgeInsets.all(0),
// //   child: CustomText(
// //     text: 'Paused Courses (0)',
// //     size: SizeConfig.blockSizeHorizontal! * 1.3,
// //     weight: FontWeight.w400,
// //     color: AppColors.blackcolors,
// //   ),
// //   onPressed: () {

// //   },
// // ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! * 1,
//                                       ),
//                                       CupertinoButton(
//                                         padding: EdgeInsets.all(0),
//                                         child: CustomText(
//                                           text: 'Ended Courses (02)',
//                                           size:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.3,
//                                           weight: FontWeight.w400,
//                                           color: AppColors.blackcolors,
//                                         ),
//                                         onPressed: () {},
//                                       )
//                                     ],
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: AppColors.whiteColor,
//                                     borderRadius: BorderRadius.circular(20),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.grey.withOpacity(0.2),
//                                         spreadRadius: 2,
//                                         blurRadius: 5,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: SizeConfig.blockSizeHorizontal! * 9,
//                                 ),
//                                 Container(
//                                   // height: SizeConfig.blockSizeVertical! * 46,
//                                   width: SizeConfig.blockSizeHorizontal! * 22,
//                                   padding: EdgeInsets.symmetric(
//                                       vertical:
//                                           SizeConfig.blockSizeHorizontal! * 1.5,
//                                       horizontal:
//                                           SizeConfig.blockSizeHorizontal! *
//                                               1.5),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(20),
//                                     color: AppColors.whitecolors,
//                                     boxShadow: AppDefaults.boxShadows,
//                                   ),
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       CustomText(
//                                         text: 'Handling Mentor',
//                                         size: SizeConfig.blockSizeHorizontal! *
//                                             1.6,
//                                         weight: FontWeight.w600,
//                                         textAlign: TextAlign.center,
//                                         color: AppColors.buttonviolet,
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 0.5,
//                                       ),
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         //  crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Image.asset(
//                                             AssetsConstants.mentorcleanimage,
//                                             height: 70,
//                                             width: 70,
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 0.1,
//                                           ),
//                                           CustomText(
//                                             text: 'John Doe',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                             weight: FontWeight.w600,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! * 1,
//                                       ),
//                                       CustomText(
//                                         text:
//                                             'Description about the mentor and the about the mentor can have any thing related to his experience',
//                                         maxLines: 3,
//                                         size: SizeConfig.blockSizeHorizontal! *
//                                             0.8,
//                                         weight: FontWeight.w400,
//                                         color: AppColors.profilegreycolor,
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 0.4,
//                                       ),
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           SvgPicture.asset(
//                                             AppIcons.emailIcon,
//                                             height: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.3,
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                           ),
//                                           CupertinoButton(
//                                             onPressed: () {},
//                                             padding: EdgeInsets.zero,
//                                             child: CustomText(
//                                               text: 'EmailIDofmentor@gmail.com',
//                                               underlinedText: true,
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   0.9,
//                                               color: AppColors.profilegreycolor,
//                                               weight: FontWeight.w400,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 0.4,
//                                       ),
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           SvgPicture.asset(
//                                             AppIcons.phoneIcon,
//                                             height: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.3,
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                           ),
//                                           CustomText(
//                                             text: '+91 9876543210',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 0.9,
//                                             color: AppColors.profilegreycolor,
//                                             weight: FontWeight.w400,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Expanded(
//                             // flex: (SizeConfig.blockSizeHorizontal! * 70).toInt(),
//                             flex: 7,
//                             child: Container(
//                               margin: EdgeInsets.symmetric(
//                                   horizontal:
//                                       SizeConfig.blockSizeHorizontal! * 3),
//                               padding: EdgeInsets.symmetric(
//                                   vertical: SizeConfig.blockSizeVertical! * 6),
//                               //color: Colors.red,
//                               height: SizeConfig.blockSizeHorizontal! * 100,
//                               child: Column(
//                                 children: [
//                                   // SizedBox(height:SizeConfig.blockSizeVertical!*0),
//                                   // Feedbacks Container
//                                   Container(
//                                     //height: SizeConfig.blockSizeVertical! * 45,
//                                     //width: SizeConfig.blockSizeHorizontal!*60,
//                                     margin: EdgeInsets.symmetric(
//                                         vertical:
//                                             SizeConfig.blockSizeVertical! * 4),
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(20),
//                                       // color: AppColors.whitecolors,
//                                       color: AppColors.whitecolors,
//                                       boxShadow: AppDefaults.boxShadows,
//                                     ),
//                                     child: SingleChildScrollView(
//                                       child: Container(
//                                         //margin: EdgeInsets.symmetric(vertical: SizeConfig.blockSizeVertical!*0),
//                                         padding: EdgeInsets.symmetric(
//                                             horizontal: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 2,
//                                             vertical:
//                                                 SizeConfig.blockSizeVertical! *
//                                                     1.5),
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'Courses',
//                                                   size: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       2.1,
//                                                   weight: FontWeight.w600,
//                                                   color: AppColors.buttonviolet,
//                                                 ),
//                                                 SizedBox(
//                                                   width: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                 ),
//                                                 Container(
//                                                   height: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       2.3,
//                                                   width: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       15,
//                                                   padding: EdgeInsets.symmetric(
//                                                       horizontal: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           1.3),
//                                                   decoration: BoxDecoration(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             10),
//                                                     color: AppColors.lightwhite,
//                                                     border: Border.all(
//                                                       color: AppColors
//                                                           .verticaldivider,
//                                                     ),
//                                                   ),
//                                                   child: Row(
//                                                     children: [
//                                                       CupertinoButton(
//                                                         padding:
//                                                             EdgeInsets.all(0),
//                                                         onPressed: () {},
//                                                         child: CustomText(
//                                                           text: 'Coach US',
//                                                           weight:
//                                                               FontWeight.w600,
//                                                           size: SizeConfig
//                                                                   .blockSizeHorizontal! *
//                                                               1.1,
//                                                           color: AppColors
//                                                               .buttonviolet,
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                           width: SizeConfig
//                                                                   .blockSizeHorizontal! *
//                                                               1),
//                                                       Container(
//                                                         height: SizeConfig
//                                                                 .blockSizeHorizontal! *
//                                                             3,
//                                                         width: 1,
//                                                         color: AppColors
//                                                             .verticaldivider,
//                                                       ),
//                                                       SizedBox(
//                                                           width: SizeConfig
//                                                                   .blockSizeHorizontal! *
//                                                               1),
//                                                       CupertinoButton(
//                                                         padding:
//                                                             EdgeInsets.all(0),
//                                                         onPressed: () {},
//                                                         child: CustomText(
//                                                           text: 'SAT Science',
//                                                           weight:
//                                                               FontWeight.w600,
//                                                           size: SizeConfig
//                                                                   .blockSizeHorizontal! *
//                                                               0.9,
//                                                           color: AppColors
//                                                               .textgrey,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             OngoingCourseCard(
//                                               title: 'SAT - Math',
//                                               progress: 14,
//                                               total: 22,
//                                               progressColor:
//                                                   AppColors.orangecolor,
//                                             ),
//                                             SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1,
//                                             ),
//                                             CustomText(
//                                               text: 'completed sessions (9)',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.6,
//                                               weight: FontWeight.w600,
//                                               color: AppColors.buttonviolet,
//                                             ),
//                                             SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeVertical! *
//                                                   2,
//                                             ),
//                                             Wrap(
//                                               spacing: 8,
//                                               runSpacing: 8,
//                                               children:
//                                                   List.generate(9, (index) {
//                                                 int numberOfStars;
//                                                 Color boxColor;
//                                                 if (index < 9) {
//                                                   if (index == 0 ||
//                                                       index == 5) {
//                                                     numberOfStars =
//                                                         4; // Boxes 1, 3, 4, and 6 have 5 stars
//                                                   } else if (index == 1 ||
//                                                       index == 6) {
//                                                     numberOfStars =
//                                                         2; // Boxes 2 and 7 have 2 stars
//                                                   } else if (index == 8) {
//                                                     numberOfStars =
//                                                         1; // Box 9 has 1 star
//                                                   } else {
//                                                     numberOfStars = 3; //
//                                                   }
//                                                   boxColor =
//                                                       AppColors.lightgreen;
//                                                 } else {
//                                                   numberOfStars =
//                                                       2; // Boxes 10, 11, and 12 have no stars
//                                                   boxColor = Colors.red
//                                                       .shade100; // Boxes with pending feedback
//                                                 }

//                                                 return Container(
//                                                   width: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       10,
//                                                   padding: EdgeInsets.all(SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       0.3),
//                                                   decoration: BoxDecoration(
//                                                     color: boxColor,
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             10),
//                                                   ),
//                                                   child: Column(
//                                                     children: [
//                                                       CustomText(
//                                                         text:
//                                                             '${index + 1} of 12',
//                                                         size: SizeConfig
//                                                                 .blockSizeHorizontal! *
//                                                             1.1,
//                                                         weight: FontWeight.w600,
//                                                       ),
//                                                       const SizedBox(height: 4),
//                                                       Wrap(
//                                                         children: List.generate(
//                                                             numberOfStars,
//                                                             (starIndex) {
//                                                           return Icon(
//                                                             Icons.star,
//                                                             color: Colors.amber,
//                                                             size: SizeConfig
//                                                                     .blockSizeHorizontal! *
//                                                                 1.1,
//                                                           );
//                                                         }),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 );
//                                               }),
//                                             ),
//                                             SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeVertical! *
//                                                   3,
//                                             ),
//                                             CustomText(
//                                               text: 'Feedback Pending (2)',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.6,
//                                               weight: FontWeight.w600,
//                                               color: AppColors.buttonviolet,
//                                             ),
//                                             GestureDetector(
//                                               onTap: () {
//                                                 showDialog(
//                                                   context: context,
//                                                   builder:
//                                                       (BuildContext context) {
//                                                     return SessionFeedbacRatingsAlertDialog();
//                                                   },
//                                                 );
//                                               },
//                                               child: Wrap(
//                                                 spacing: 8,
//                                                 runSpacing: 8,
//                                                 children:
//                                                     List.generate(2, (index) {
//                                                   // Determine the number of stars and background color for each box based on the index
//                                                   int numberOfStars;
//                                                   Color boxColor;
//                                                   if (index < 2) {
//                                                     if (index == 0 ||
//                                                         index == 5) {
//                                                       numberOfStars = 4;
//                                                     } else if (index == 1 ||
//                                                         index == 6) {
//                                                       numberOfStars = 2;
//                                                     } else if (index == 8) {
//                                                       numberOfStars = 1;
//                                                     } else {
//                                                       numberOfStars = 3;
//                                                     }
//                                                     boxColor = AppColors.pink;
//                                                   } else {
//                                                     numberOfStars = 2;
//                                                     boxColor =
//                                                         Colors.red.shade100;
//                                                   }

//                                                   return Container(
//                                                     width: SizeConfig
//                                                             .blockSizeHorizontal! *
//                                                         12,
//                                                     padding: EdgeInsets.all(
//                                                         SizeConfig
//                                                                 .blockSizeHorizontal! *
//                                                             0.2),
//                                                     decoration: BoxDecoration(
//                                                       color: boxColor,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               10),
//                                                     ),
//                                                     child: Column(
//                                                       children: [
//                                                         CustomText(
//                                                           text:
//                                                               '${index + 10} of 12',
//                                                           size: SizeConfig
//                                                                   .blockSizeHorizontal! *
//                                                               1.1,
//                                                           weight:
//                                                               FontWeight.w600,
//                                                         ),
//                                                         const SizedBox(
//                                                             height: 4),
//                                                         Wrap(
//                                                           // spacing: 4,
//                                                           children:
//                                                               List.generate(
//                                                                   numberOfStars,
//                                                                   (starIndex) {
//                                                             return Icon(
//                                                               Icons.star_border,
//                                                               color: AppColors
//                                                                   .starblack,
//                                                               size: SizeConfig
//                                                                       .blockSizeHorizontal! *
//                                                                   1.1,
//                                                             );
//                                                           }),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   );
//                                                 }),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ),

//                                   Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Stack(
//                                         children: [
//                                           Container(
//                                             //   height: SizeConfig.blockSizeHorizontal!*10,
//                                             // width: SizeConfig.blockSizeHorizontal!*70,
//                                             padding: EdgeInsets.all(8),
//                                             decoration: BoxDecoration(
//                                               color: AppColors.primary,
//                                               boxShadow: AppDefaults.boxShadows,
//                                               borderRadius:
//                                                   BorderRadius.circular(20),
//                                             ),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceBetween,
//                                                   children: [
//                                                     CustomText(
//                                                       text:
//                                                           'Mentor Notes about the student',
//                                                       weight: FontWeight.w600,
//                                                       size: 16,
//                                                       color: AppColors
//                                                           .buttonviolet,
//                                                     ),
//                                                     CupertinoButton(
//                                                       padding:
//                                                           EdgeInsets.all(0),
//                                                       onPressed: _toggleEditing,
//                                                       child: CustomText(
//                                                         text: 'Edit',
//                                                         weight: FontWeight.w300,
//                                                         size: 16,
//                                                         color: AppColors
//                                                             .editbutton,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 SizedBox(height: 8),
//                                                 _isEditing
//                                                     ? TextFormField(
//                                                         controller:
//                                                             _textEditingController,
//                                                         maxLines: 5,
//                                                         decoration:
//                                                             InputDecoration(
//                                                           contentPadding:
//                                                               EdgeInsets.all(0),
//                                                         ),
//                                                       )
//                                                     : Text(
//                                                         _noteText,
//                                                         style: TextStyle(
//                                                             fontSize: 16),
//                                                       ),
//                                               ],
//                                             ),
//                                           ),
//                                           if (_isEditing)
//                                             Positioned(
//                                               bottom: 8,
//                                               left: 8,
//                                               right: 8,
//                                               child: Center(
//                                                 child: ElevatedButton(
//                                                   onPressed: _saveText,
//                                                   child: Text('OK'),
//                                                 ),
//                                               ),
//                                             ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
// }

// class OngoingCourseCard extends StatelessWidget {
//   final String title;
//   final int progress;
//   final int total;
//   final Color progressColor;

//   OngoingCourseCard({
//     required this.title,
//     required this.progress,
//     required this.total,
//     required this.progressColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         height: SizeConfig.blockSizeVertical! * 10,
//         width: double.maxFinite,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: SizeConfig.blockSizeHorizontal! * 0.5),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Spacer(),
//                     Row(
//                       children: [
//                         CustomText(
//                           text: title,
//                           weight: FontWeight.bold,
//                           size: SizeConfig.blockSizeHorizontal! * 1.3,
//                         ),
//                         SizedBox(
//                           width: SizeConfig.blockSizeHorizontal! * 1,
//                         ),
//                         Expanded(
//                           child: LinearProgressIndicator(
//                             value: progress / total,
//                             backgroundColor: Colors.grey[300],
//                             color: progressColor,
//                             minHeight: 13,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         SizedBox(
//                           width: SizeConfig.blockSizeHorizontal! * 1,
//                         ),
//                         CustomText(
//                           text: '$progress/$total',
//                           size: SizeConfig.blockSizeHorizontal! * 0.9,
//                           weight: FontWeight.bold,
//                         ),
//                       ],
//                     ),
//                     //SizedBox(height: SizeConfig.blockSizeVertical!*0.5),
//                     SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.3),

//                     Spacer(),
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
