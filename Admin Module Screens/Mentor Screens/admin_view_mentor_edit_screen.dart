// ignore_for_file: sort_child_properties_last

import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';

// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:northgateapp/widgets/custom_textfield.dart';

import '../../../Bloc/Admin Module Screens/Mentor Info Screen/bloc/admin_view_mentor_info_screen_bloc.dart';
import '../../../Helper/size_config.dart';
import '../../../Models/course_model.dart';

// class AdminViewMentorEditScreen extends StatefulWidget {
//   // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   final String mentorDocId;

//   const AdminViewMentorEditScreen({super.key, required this.mentorDocId});

//   @override
//   State<AdminViewMentorEditScreen> createState() =>
//       _AdminViewMentorEditScreenState();
// }

// class _AdminViewMentorEditScreenState extends State<AdminViewMentorEditScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderSide: const BorderSide(color: AppColors.drivelink, width: 2),
//     borderRadius: BorderRadius.circular(7),
//   );
//   late AdminViewMentorInfoScreenBloc bloc;
//   String? mentorFirstNameError;
//   String? mentortLastNameError;
//   String? mentorPhoneNumberError;
//   String? mentorEmailIdError;
//   @override
//   void initState() {
//     bloc = AdminViewMentorInfoScreenBloc(mentorDocId: widget.mentorDocId)
//       ..add(AdminViewMentorInfoScreenInitialEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(body: LayoutBuilder(builder: (context, constraints) {
//       return BlocListener<AdminViewMentorInfoScreenBloc,
//           AdminViewMentorInfoScreenState>(
//         bloc: bloc,
//         listener: (context, state) {
//           if (state is AdminViewMentorInfoScreenInitialSuccessState) {
//             EasyLoading.dismiss();
//           } else if (state is AdminViewMentorInfoScreenRemoveCourseErrorState) {
//             EasyLoading.showError(
//                 "Mentor is already assigned to a students for the selected course pls do remove it to remove the mentor from the course");
//           } else if (state
//               is AdminViewMentorInfoScreenRemoveCourseSuccessState) {
//                  EasyLoading.showSuccess(
//                 "Mentor removed from the course successfully");
//             bloc.add(AdminViewMentorInfoScreenInitialEvent());
           
//           } else if(state is AdminViewMentorInfoScreenAddCourseSuccessState){
//             EasyLoading.showSuccess(
//                 "Mentor added to the course successfully");

//             bloc.add(AdminViewMentorInfoScreenInitialEvent());
//           }
//         },
//         child: BlocBuilder<AdminViewMentorInfoScreenBloc,
//             AdminViewMentorInfoScreenState>(
//           bloc: bloc,
//           builder: (context, state) {
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                     top: SizeConfig.blockSizeVertical! * 4,
//                     left: SizeConfig.blockSizeVertical! * 4,
//                     right: SizeConfig.blockSizeVertical! * 4,
//                     bottom: SizeConfig.blockSizeVertical! * 2),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                           child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           CustomText(
//                             text: 'Mentor Info',
//                             weight: FontWeight.w700,
//                             size: SizeConfig.blockSizeHorizontal! * 2.2,
//                             color: AppColors.buttonviolet,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(0),
//                             child: CupertinoButton(
//                                 minSize: 1,
//                                 color: AppColors.bluebuttoncolor,
//                                 child: CustomText(
//                                   text: 'Update',
//                                   size: SizeConfig.blockSizeHorizontal! * 1,
//                                   weight: FontWeight.w700,
//                                   color: AppColors.whiteColor,
//                                 ),
//                                 onPressed: () {}),
//                           )
//                         ],
//                       )),
//                       SizedBox(
//                         height: SizeConfig.blockSizeHorizontal! * 1,
//                       ),
//                       Row(children: [
//                         Flexible(
//                           flex: 7,
//                           child: Column(
//                             children: [
//                               Container(
//                                 //      height: SizeConfig.blockSizeVertical! * 70,
//                                 // color: AppColors.whiteColor,
//                                 decoration: BoxDecoration(
//                                   color: AppColors.whiteColor,
//                                   borderRadius: BorderRadius.circular(20),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.grey.withOpacity(0.2),
//                                       spreadRadius: 2,
//                                       blurRadius: 5,
//                                     ),
//                                   ],
//                                 ),
//                                 child: Padding(
//                                   padding: EdgeInsets.only(
//                                       top: SizeConfig.blockSizeHorizontal! * 3,
//                                       left: SizeConfig.blockSizeHorizontal! * 4,
//                                       right:
//                                           SizeConfig.blockSizeHorizontal! * 4,
//                                       bottom:
//                                           SizeConfig.blockSizeVertical! * 3),
//                                   child: SingleChildScrollView(
//                                     child: Column(
//                                       mainAxisSize: MainAxisSize.min,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             CustomText(
//                                               text: 'BASIC INFO',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.2,
//                                               color: AppColors.blackcolors,
//                                               weight: FontWeight.w700,
//                                             ),
//                                             SizedBox(
//                                               width: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   2,
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height:
//                                               SizeConfig.blockSizeVertical! * 2,
//                                         ),
//                                         Divider(
//                                           thickness:
//                                               SizeConfig.blockSizeVertical! *
//                                                   0.3,
//                                           color: AppColors.dividergrey,
//                                         ),
//                                         SizedBox(
//                                           height:
//                                               SizeConfig.blockSizeVertical! * 2,
//                                         ),
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               flex: 6,
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       CustomText(
//                                                         text: 'FIRST NAME',
//                                                         size: SizeConfig
//                                                                 .blockSizeHorizontal! *
//                                                             1,
//                                                         weight: FontWeight.w400,
//                                                         color: AppColors
//                                                             .blackcolors,
//                                                       ),
//                                                       CustomText(
//                                                         text: "*",
//                                                         size: 20,
//                                                         weight: FontWeight.w500,
//                                                         color:
//                                                             AppColors.redColor,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: SizeConfig
//                                                             .blockSizeVertical! *
//                                                         1,
//                                                   ),
//                                                   CustomTextfield(
//                                                     forNotesField: true,
//                                                     controller: bloc
//                                                         .mentorFirstNameController,
//                                                     validator: (value) {
//                                                       if (value != null &&
//                                                           value.isEmpty) {
//                                                         return 'Please enter the First Name.';
//                                                       }
//                                                     },
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   2,
//                                             ),
//                                             Expanded(
//                                               flex: 4,
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       CustomText(
//                                                         text: 'LAST NAME',
//                                                         size: SizeConfig
//                                                                 .blockSizeHorizontal! *
//                                                             1,
//                                                         weight: FontWeight.w400,
//                                                         color: AppColors
//                                                             .blackcolors,
//                                                       ),
//                                                       CustomText(
//                                                         text: "*",
//                                                         size: 20,
//                                                         weight: FontWeight.w500,
//                                                         color:
//                                                             AppColors.redColor,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: SizeConfig
//                                                             .blockSizeVertical! *
//                                                         1,
//                                                   ),
//                                                   CustomTextfield(
//                                                     forNotesField: true,
//                                                     controller: bloc
//                                                         .mentorLastNameController,
//                                                     validator: (value) {
//                                                       if (value != null &&
//                                                           value.isEmpty) {
//                                                         return 'Please enter the Last Name.';
//                                                       }
//                                                     },
//                                                   )
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height:
//                                               SizeConfig.blockSizeVertical! * 2,
//                                         ),
//                                         Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'Phone Number',
//                                                   size: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   weight: FontWeight.w400,
//                                                   color: AppColors.blackcolors,
//                                                 ),
//                                                 CustomText(
//                                                   text: "*",
//                                                   size: 20,
//                                                   weight: FontWeight.w500,
//                                                   color: AppColors.redColor,
//                                                 ),
//                                               ],
//                                             ),
//                                             SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeVertical! *
//                                                   1,
//                                             ),
//                                             SingleChildScrollView(
//                                               child: Row(
//                                                 children: [
//                                                   // Country Code TextField
//                                                   SizedBox(
//                                                     width: SizeConfig
//                                                             .blockSizeHorizontal! *
//                                                         42,
//                                                     child: CustomTextfield(
//                                                       forNotesField: true,
//                                                       controller: bloc
//                                                           .mentorPhoneNumberController,
//                                                       keyboardType:
//                                                           TextInputType.number,
//                                                       inputFormatters: <TextInputFormatter>[
//                                                         FilteringTextInputFormatter
//                                                             .allow(RegExp(
//                                                                 r'[0-9]')),
//                                                         LengthLimitingTextInputFormatter(
//                                                             10)
//                                                       ],
//                                                       textInputAction:
//                                                           TextInputAction.next,
//                                                       onChanged: (value) {
//                                                         // if (value.isEmpty) {
//                                                         //   setState(() {
//                                                         //     mentorPhoneNumberError =
//                                                         //         'enter the phone number.';
//                                                         //   });
//                                                         // } else {
//                                                         //   setState(() {
//                                                         //     mentorPhoneNumberError =
//                                                         //         null;
//                                                         //   });
//                                                         // }
//                                                       },
//                                                       prefixIcon:
//                                                           CupertinoButton(
//                                                         padding:
//                                                             EdgeInsets.all(0),
//                                                         minSize: 2,
//                                                         onPressed: () {
//                                                           showCountryPicker(
//                                                             context: context,
//                                                             showPhoneCode: true,
//                                                             useSafeArea: false,
//                                                             countryListTheme:
//                                                                 CountryListThemeData(
//                                                               flagSize: 25,
//                                                               backgroundColor:
//                                                                   Colors.white,
//                                                               textStyle: const TextStyle(
//                                                                   fontSize: 16,
//                                                                   color: Colors
//                                                                       .blueGrey),
//                                                               bottomSheetHeight:
//                                                                   SizeConfig
//                                                                           .blockSizeVertical! *
//                                                                       95, // Optional. Country list modal height
//                                                               //Optional. Sets the border radius for the bottomsheet.
//                                                               borderRadius:
//                                                                   const BorderRadius
//                                                                       .only(
//                                                                 topLeft: Radius
//                                                                     .circular(
//                                                                         20.0),
//                                                                 topRight: Radius
//                                                                     .circular(
//                                                                         20.0),
//                                                               ),
//                                                               //Optional. Styles the search field.
//                                                               inputDecoration: InputDecoration(
//                                                                   labelText:
//                                                                       'Search',
//                                                                   hintText:
//                                                                       'Start typing to search',
//                                                                   prefixIcon:
//                                                                       const Icon(
//                                                                           Icons
//                                                                               .search),
//                                                                   border:
//                                                                       reusableOutlineInputBorder),
//                                                             ),
//                                                             onSelect: (Country
//                                                                 country) {
//                                                               setState(
//                                                                 () {
//                                                                   bloc.defaultPhoneCode =
//                                                                       country
//                                                                           .phoneCode;
//                                                                   bloc.defaultCountryName =
//                                                                       country
//                                                                           .name;
//                                                                   bloc.defaultCountryLocale =
//                                                                       country
//                                                                           .countryCode;
//                                                                 },
//                                                               );
//                                                             },
//                                                           );
//                                                         },
//                                                         child: CustomText(
//                                                           text:
//                                                               "+${bloc.defaultPhoneCode}",
//                                                         ),
//                                                       ),
//                                                       hintText:
//                                                           "Company Phone Number",
//                                                       validator: (userName) {
//                                                         if (userName != null &&
//                                                             userName.isEmpty) {
//                                                           return 'Enter Phone Number';
//                                                         } else {
//                                                           return null;
//                                                         }
//                                                       },
//                                                     ),
//                                                   ),
//                                                   if (mentorPhoneNumberError !=
//                                                       null)
//                                                     Text(
//                                                       mentorPhoneNumberError!,
//                                                       style: TextStyle(
//                                                           color: Colors.red),
//                                                     ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           width:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   2,
//                                         ),
//                                         Row(
//                                           children: [
//                                             CustomText(
//                                               text: 'EMAIL',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1,
//                                               weight: FontWeight.w400,
//                                               color: AppColors.blackcolors,
//                                             ),
//                                             CustomText(
//                                               text: "*",
//                                               size: 20,
//                                               weight: FontWeight.w500,
//                                               color: AppColors.redColor,
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height:
//                                               SizeConfig.blockSizeVertical! * 1,
//                                         ),
//                                         CustomTextfield(
//                                           keyboardType: TextInputType.text,
//                                           makeCaps: true,
//                                           forNotesField: true,
//                                           controller:
//                                               bloc.mentorEmailController,
//                                           validator: (value) {
//                                             if (value != null &&
//                                                 value.isEmpty) {
//                                               return 'Please enter the Email Id.';
//                                             }
//                                           },
//                                         ),
//                                         SizedBox(
//                                           height:
//                                               SizeConfig.blockSizeVertical! * 2,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SingleChildScrollView(
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.5,
//                                           vertical:
//                                               SizeConfig.blockSizeVertical! *
//                                                   1.3),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           Row(
//                                             mainAxisSize: MainAxisSize.min,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   CustomText(
//                                                     text:
//                                                         'Current Price /Session',
//                                                     weight: FontWeight.w400,
//                                                     color:
//                                                         AppColors.blackcolors,
//                                                     size: SizeConfig
//                                                             .blockSizeHorizontal! *
//                                                         1.1,
//                                                   ),
//                                                   CustomText(
//                                                     text: "*",
//                                                     size: 20,
//                                                     weight: FontWeight.w500,
//                                                     color: AppColors.redColor,
//                                                   ),
//                                                 ],
//                                               ),
//                                               SizedBox(
//                                                 width: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     2,
//                                               ),
//                                               SizedBox(
//                                                 width: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     9,
//                                                 child: TextFormField(
//                                                   // initialValue: '1000 INR',
//                                                   keyboardType:
//                                                       TextInputType.number,
//                                                   controller: bloc
//                                                       .mentorCurrentPriceController,
//                                                   inputFormatters: <TextInputFormatter>[
//                                                     FilteringTextInputFormatter
//                                                         .allow(
//                                                             RegExp(r'[0-9]')),
//                                                     LengthLimitingTextInputFormatter(
//                                                         10)
//                                                   ],
//                                                   decoration: InputDecoration(
//                                                       border:
//                                                           reusableOutlineInputBorder,
//                                                       enabledBorder:
//                                                           reusableOutlineInputBorder,
//                                                       focusedBorder:
//                                                           reusableOutlineInputBorder),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.whiteColor,
//                                         borderRadius: BorderRadius.circular(20),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Colors.grey.withOpacity(0.2),
//                                             spreadRadius: 2,
//                                             blurRadius: 5,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width:
//                                           SizeConfig.blockSizeHorizontal! * 1,
//                                     ),
//                                     Container(
//                                       margin: EdgeInsets.symmetric(
//                                           vertical:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   3),
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.2,
//                                           vertical:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.3),
//                                       height:
//                                           SizeConfig.blockSizeVertical! * 25,
//                                       width:
//                                           SizeConfig.blockSizeHorizontal! * 20,
//                                       child: SingleChildScrollView(
//                                         child: Column(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 CustomText(
//                                                   text: 'Training Modules',
//                                                   size: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   weight: FontWeight.w600,
//                                                   color: AppColors.blackcolors,
//                                                 ),
//                                                 CupertinoButton(
//                                                     child: CustomText(
//                                                       text: 'Add',
//                                                       size: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           0.9,
//                                                       weight: FontWeight.w400,
//                                                       color: AppColors
//                                                           .buttonviolet,
//                                                     ),
//                                                     onPressed: () {}),
//                                               ],
//                                             ),
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 CustomText(
//                                                   text: 'Origination function ',
//                                                   size: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   weight: FontWeight.w400,
//                                                   color: AppColors.blackcolors,
//                                                 ),
//                                                 CupertinoButton(
//                                                     child: const Icon(
//                                                       Icons.close,
//                                                       color: AppColors
//                                                           .buttonviolet,
//                                                     ),
//                                                     onPressed: () {}),
//                                               ],
//                                             ),
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 CustomText(
//                                                   text: 'HR Training cc',
//                                                   size: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   weight: FontWeight.w400,
//                                                   color: AppColors.blackcolors,
//                                                 ),
//                                                 CupertinoButton(
//                                                     child: const Icon(
//                                                       Icons.close,
//                                                       color: AppColors
//                                                           .buttonviolet,
//                                                     ),
//                                                     onPressed: () {}),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.whiteColor,
//                                         borderRadius: BorderRadius.circular(20),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Colors.grey.withOpacity(0.2),
//                                             spreadRadius: 2,
//                                             blurRadius: 5,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Container(
//                               margin: EdgeInsets.all(
//                                   SizeConfig.blockSizeHorizontal! * 1.4),
//                               padding: EdgeInsets.all(
//                                   SizeConfig.blockSizeHorizontal! * 1.4),
//                               height: SizeConfig.blockSizeHorizontal! * 20,
//                               width: SizeConfig.blockSizeHorizontal! * 35,
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(20),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 2,
//                                     blurRadius: 5,
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CustomText(
//                                         text: 'Assigned Courses',
//                                         size: SizeConfig.blockSizeHorizontal! *
//                                             1.2,
//                                         weight: FontWeight.w700,
//                                       ),
//                                       CustomText(
//                                         text: "*",
//                                         size: 20,
//                                         weight: FontWeight.w500,
//                                         color: AppColors.redColor,
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height:
//                                         SizeConfig.blockSizeHorizontal! * 1.5,
//                                   ),
//                                   Expanded(
//                                     child: _buildSwitchTileEditMentor(),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             mentorPerformanceWidget(context),
//                           ],
//                         ),
//                       ]),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     }));
//   }

//   Container mentorPerformanceWidget(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.only(
//           left: SizeConfig.blockSizeHorizontal! * 1.2,
//           right: SizeConfig.blockSizeHorizontal! * 1.2,
//           top: SizeConfig.blockSizeHorizontal! * 1,
//           bottom: SizeConfig.blockSizeHorizontal! * 1.3),
//       // height: SizeConfig.blockSizeVertical! * 40,
//       width: SizeConfig.blockSizeHorizontal! * 35,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CustomText(
//             text: 'Mentor Performance Stats',
//             size: SizeConfig.blockSizeHorizontal! * 1.3,
//             weight: FontWeight.w600,
//             color: AppColors.blackcolors,
//           ),
//           SizedBox(
//             height: SizeConfig.blockSizeHorizontal! * 1.5,
//           ),
//           Row(
//             children: [
//               CustomText(
//                 text: 'Number of Active students :',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CustomText(
//                 text: '  22',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CupertinoButton(
//                   padding: const EdgeInsets.all(0),
//                   child: CustomText(
//                     text: '(View)',
//                     weight: FontWeight.w400,
//                     color: Colors.blue,
//                     size: SizeConfig.blockSizeHorizontal! * 1.1,
//                   ),
//                   onPressed: () {})
//             ],
//           ),
//           SizedBox(
//             height: SizeConfig.blockSizeHorizontal! * 0.5,
//           ),
//           Row(
//             children: [
//               CustomText(
//                 text: 'Number of Upcoming students :',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CustomText(
//                 text: '  22',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CupertinoButton(
//                   padding: const EdgeInsets.all(0),
//                   child: CustomText(
//                     text: '(View)',
//                     weight: FontWeight.w400,
//                     color: Colors.blue,
//                     size: SizeConfig.blockSizeHorizontal! * 1.1,
//                   ),
//                   onPressed: () {})
//             ],
//           ),
//           SizedBox(
//             height: SizeConfig.blockSizeHorizontal! * 0.5,
//           ),
//           Row(
//             children: [
//               CustomText(
//                 text: 'Number of Alumni students :',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CustomText(
//                 text: '  22',
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//               ),
//               CupertinoButton(
//                   padding: const EdgeInsets.all(0),
//                   child: CustomText(
//                     text: '(View)',
//                     weight: FontWeight.w400,
//                     color: Colors.blue,
//                     size: SizeConfig.blockSizeHorizontal! * 1.1,
//                   ),
//                   onPressed: () {})
//             ],
//           ),
//           SizedBox(
//             height: SizeConfig.blockSizeHorizontal! * 1,
//           ),
//           Row(
//             children: [
//               CustomText(
//                 text: 'Average Star Rating  : 3 / 5',
//                 size: SizeConfig.blockSizeHorizontal! * 1.3,
//                 weight: FontWeight.w400,
//                 color: AppColors.blackcolors,
//               ),
//               SizedBox(
//                 width: SizeConfig.blockSizeHorizontal! * 2,
//               ),
//               const Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.star,
//                     color: Colors.amber,
//                     size: 30.0,
//                   ),
//                   Icon(
//                     Icons.star,
//                     color: Colors.amber,
//                     size: 30.0,
//                   ),
//                   Icon(
//                     Icons.star,
//                     color: Colors.amber,
//                     size: 30.0,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           SizedBox(
//             height: SizeConfig.blockSizeHorizontal! * 1,
//           ),
//           Row(
//             children: [
//               CupertinoButton(
//                 padding: const EdgeInsets.all(0),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: SizeConfig.blockSizeHorizontal! * 2,
//                       vertical: SizeConfig.blockSizeHorizontal! * 0.5),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: AppColors.drivelink,
//                       width: 2,
//                     ),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: CustomText(
//                     text: 'View All Feedbacks',
//                     size: SizeConfig.blockSizeHorizontal! * 1.3,
//                     weight: FontWeight.w400,
//                     color: AppColors.blackcolors,
//                   ),
//                 ),
//                 onPressed: () {
//                   Navigator.of(context).pushNamed(
//                     Routes.adminMentorPerformenceFeedback,
//                   );
//                 },
//               ),
//               SizedBox(
//                 width: SizeConfig.blockSizeHorizontal! * 1,
//               ),
//               CupertinoButton(
//                 padding: const EdgeInsets.all(0),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: SizeConfig.blockSizeHorizontal! * 2,
//                       vertical: SizeConfig.blockSizeHorizontal! * 0.5),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: AppColors.drivelink,
//                       width: 2,
//                     ),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: CustomText(
//                     text: 'Session History',
//                     size: SizeConfig.blockSizeHorizontal! * 1.3,
//                     weight: FontWeight.w400,
//                     color: AppColors.blackcolors,
//                   ),
//                 ),
//                 onPressed: () {
//                   Navigator.of(context).pushNamed(
//                     Routes.mentorPaymentScreen,
//                   );
//                 },
//               )
//             ],
//           )
//         ],
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.whiteColor,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSwitchTileEditMentor() {
//     return StreamBuilder<QuerySnapshot<Object?>>(
//       stream: bloc.courseStream, // Firestore stream
//       builder: (context, snapshot) {
//         if (!snapshot.hasData ||
//             snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }

//         // Handle no data available
//         if (snapshot.data!.docs.isEmpty) {
//           return Center(child: Text('No courses available'));
//         }

//         return ListView.builder(
//           shrinkWrap: true,
//           itemCount: snapshot.data!.docs.length,
//           itemBuilder: (context, index) {
//             // Convert the Firestore document into a CourseModel
//             CourseModel courseModel = CourseModel.fromJson(
//               snapshot.data!.docs[index].data() as Map<String, dynamic>,
//             );

//             bool isSwitchedOn = false; // Initial state for the toggle
//             if (bloc.selectedCourses.contains(snapshot.data!.docs[index].id)) {
//               isSwitchedOn = true;
//             }

//             // Add a switch toggle to each course title
//             return Column(
//               children: [
//                 ListTile(
//                   title: CustomText(
//                     text: courseModel.title ?? 'Unknown Title',
//                     color: AppColors.satmathtext,
//                     size: SizeConfig.blockSizeHorizontal! * 1.2,
//                     weight: FontWeight.w400,
//                   ),
//                   trailing: StatefulBuilder(
//                     builder: (context, setState) {
//                       return Switch(
//                         value: isSwitchedOn,
//                         onChanged: (bool value) {
//                           setState(() {
//                             isSwitchedOn = value;
//                             if (value) {
//                                bloc.selectedCourseDocId =
//                                   snapshot.data!.docs[index].id;
//                               bloc.add(
//                                   AdminViewMentorInfoScreenAddCourseEvent());
                              
//                             } else {
//                               bloc.selectedCourseDocId =
//                                   snapshot.data!.docs[index].id;
//                               bloc.add(
//                                   AdminViewMentorInfoScreenRemoveCourseEvent());
//                               // bloc.selectedCourses
//                               //     .remove(snapshot.data!.docs[index].id);
//                             }
//                           });
//                         },
//                         activeColor: Colors.green,
//                         inactiveThumbColor: Colors.grey,
//                         inactiveTrackColor: Colors.grey.shade400,
//                       );
//                     },
//                   ),
//                 ),
//                 Divider(
//                   thickness: SizeConfig.blockSizeVertical! * 0.2,
//                   color: AppColors.dividergrey,
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _buildSwitchTileMentorInfo(
//       String title, bool value, Function(bool) onChanged) {
//     return ListTile(
//       title: CustomText(
//         text: title,
//         color: AppColors.satmathtext,
//         size: SizeConfig.blockSizeHorizontal! * 1.2,
//         weight: FontWeight.w400,
//       ),
//       trailing: Switch(
//         value: value,
//         onChanged: onChanged,
//         activeColor: Colors.green,
//         inactiveThumbColor: Colors.grey,
//         inactiveTrackColor: Colors.grey.shade400,
//       ),
//     );
//   }
// }
