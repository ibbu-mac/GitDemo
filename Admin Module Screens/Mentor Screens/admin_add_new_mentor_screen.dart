// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Constants/string_constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/Mentor%20Models/add_new_mentor_model.dart';
// import 'package:northgateapp/Models/course_model.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:northgateapp/widgets/custom_textfield.dart';
// import 'package:country_picker/country_picker.dart';
import '../../../Bloc/Admin Module Screens/AdminAddNewMentorScreen/bloc/admin_add_new_mentor_screen_bloc.dart';
import '../../../Bloc/Admin Module Screens/Main Course Listing Screen/bloc/admin_view_main_course_listing_screen_bloc.dart';
import '../../../Constants/app_colors.dart';
import '../../../Constants/string_constants.dart';
import '../../../Constants/utilities.dart';
import '../../../Helper/routes.dart';
import '../../../Helper/size_config.dart';
import '../../../Models/Mentor Models/add_new_mentor_model.dart';
import '../../../Models/course_model.dart';
import '../../../Models/mentor_model.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/custom_textfield.dart';

// class AdminAddNewMentorScreen extends StatefulWidget {
//   final AddAndEditMentorModel? addNewMentorModel;
//   final String? documentId;

//   AdminAddNewMentorScreen({
//     super.key,
//     this.addNewMentorModel,
//     this.documentId,
//   });

//   @override
//   State<AdminAddNewMentorScreen> createState() =>
//       _AdminAddNewMentorScreenState();
// }

// class _AdminAddNewMentorScreenState extends State<AdminAddNewMentorScreen> {
//   void _openBottomSheet(List<MentorTrainingModel> mentorTrainingList) {
//     List<String> tempSelectedTitles = List.from(selectedTitles);
//     List<MentorTrainingModel> tempMentorTrainingList = [];

//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         return StatefulBuilder(
//           builder: (BuildContext context, StateSetter setBottomSheetState) {
//             return Container(
//               padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal! * 3),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CustomText(
//                     text: "Select Training Modules",
//                     size: SizeConfig.blockSizeHorizontal! * 1.5,
//                     weight: FontWeight.bold,
//                     color: AppColors.blackcolors,
//                   ),
//                   SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: mentorTrainingList.length,
//                       itemBuilder: (context, index) {
//                         MentorTrainingModel mentorTrainingModel =
//                             mentorTrainingList[index];

//                         return CheckboxListTile(
//                           title: Text(mentorTrainingModel.title!),
//                           value: tempSelectedTitles
//                               .contains(mentorTrainingModel.title),
//                           onChanged: (bool? value) {
//                             setBottomSheetState(() {
//                               if (value == true) {
//                                 tempSelectedTitles
//                                     .add(mentorTrainingModel.title!);
//                                 tempMentorTrainingList.add(mentorTrainingModel);
//                               } else {
//                                 tempSelectedTitles
//                                     .remove(mentorTrainingModel.title);
//                                 tempMentorTrainingList
//                                     .remove(mentorTrainingModel);
//                               }
//                             });
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CupertinoButton(
//                         onPressed: () {
//                           Navigator.pop(context); // Close without saving
//                         },
//                         child: Text("Cancel"),
//                       ),
//                       CupertinoButton(
//                         onPressed: () {
//                           setState(() {
//                             List<String> mentorTrainingDocIdList = [];
//                             for (var i = 0;
//                                 i < tempMentorTrainingList.length;
//                                 i++) {
//                               mentorTrainingDocIdList
//                                   .add(tempMentorTrainingList[i].docId!);
//                             }
//                             bloc.selectedTrainingModulesDocId
//                                 .addAll(mentorTrainingDocIdList);

//                             selectedTitles =
//                                 tempSelectedTitles; // Update main list with selected titles
//                           });
//                           Navigator.pop(context); // Close and apply changes
//                         },
//                         child: Text("OK"),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   // late AdminViewMainCourseListingScreenBloc blocMainCourseListingScreen;

//   List<String> selectedTitles = [];
//   late AdminAddNewMentorScreenBloc bloc;
//   String? mentorFirstNameError;
//   String? mentortLastNameError;
//   String? mentorPhoneNumberError;
//   String? mentorEmailIdError;
//   bool isSatMathsOn = true;
//   bool isSatScienceOn = true;
//   bool isCoachMeOn = false;
//   bool isUkEduOn = true;
//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderSide: BorderSide(color: AppColors.drivelink, width: 2),
//     borderRadius: BorderRadius.circular(7),
//   );

//   //Validator for e mail
//   bool _isValidEmail(String email) {
//     // Simple email validation using a regular expression.
//     // Customize the regex pattern as per your specific email format requirements.
//     final RegExp regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return regex.hasMatch(email);
//   }

//   @override
//   void initState() {
//     bloc = AdminAddNewMentorScreenBloc()
//       ..add(AdminAddNewMentorScreenInitialEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(
//       body: BlocListener<AdminAddNewMentorScreenBloc,
//           AdminAddNewMentorScreenState>(
//         bloc: bloc,
//         listener: (context, state) {
//           if (state is AdminAddNewMentorScreenServiceCallSuccessState) {
//             EasyLoading.showSuccess('Mentor Added Successfully');
//             Navigator.of(context).pushNamed(
//               Routes.adminMentorListingScreen,
//             );
//           } else if (state is AdminAddNewMentorScreenServiceCallErrorState) {
//             EasyLoading.showError('Error: Please enter the mentor correct');
//           }
//         },
//         child: BlocBuilder<AdminAddNewMentorScreenBloc,
//             AdminAddNewMentorScreenState>(
//           bloc: bloc,
//           builder: (context, state) {
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                     top: SizeConfig.blockSizeVertical! * 3,
//                     left: SizeConfig.blockSizeVertical! * 4,
//                     right: SizeConfig.blockSizeVertical! * 4,
//                     bottom: SizeConfig.blockSizeVertical! * 2),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                         //  color: Colors.green,
//                         child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         CustomText(
//                           text: 'Add New Mentor',
//                           weight: FontWeight.w700,
//                           size: SizeConfig.blockSizeHorizontal! * 2.2,
//                           color: AppColors.buttonviolet,
//                         ),
//                         Row(
//                           children: [
//                             CupertinoButton(
//                               padding: EdgeInsets.all(0),
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                     horizontal:
//                                         SizeConfig.blockSizeHorizontal! * 2,
//                                     vertical:
//                                         SizeConfig.blockSizeHorizontal! * 0.5),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: AppColors.buttonviolet,
//                                     width: 2,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: CustomText(
//                                   text: 'Cancel',
//                                   size: SizeConfig.blockSizeHorizontal! * 1.3,
//                                   weight: FontWeight.w400,
//                                   color: AppColors.blackcolors,
//                                 ),
//                               ),
//                               onPressed: () {
//                                 Navigator.of(context).pushNamed(
//                                   Routes.adminMentorListingScreen,
//                                 );
//                               },
//                             ),
//                             SizedBox(
//                               width: SizeConfig.blockSizeHorizontal! * 1,
//                             ),
//                             CupertinoButton(
//                               minSize: 1,
//                               color: AppColors.bluebuttoncolor,
//                               child: CustomText(
//                                 text: 'Send Invite',
//                                 size: SizeConfig.blockSizeHorizontal! * 1,
//                                 weight: FontWeight.w700,
//                                 color: AppColors.whiteColor,
//                               ),
//                               onPressed: () {
//                                 if (bloc.mentorFirstNameController.text
//                                         .trim()
//                                         .isEmpty ||
//                                     bloc.mentorLastNameController.text
//                                         .trim()
//                                         .isEmpty ||
//                                     bloc.mentorPhoneNumberController.text
//                                         .trim()
//                                         .isEmpty ||
//                                     bloc.mentorEmailController.text
//                                         .trim()
//                                         .isEmpty ||
//                                     bloc.mentorCurrentPriceController.text
//                                         .trim()
//                                         .isEmpty) {
//                                   showToast("Please fill all required fields");
//                                   return;
//                                 }
//                                 EasyLoading.show(
//                                     status: StringConstants.loadingText);
//                                 bloc.add(
//                                   AdminAddNewMentorScreenServiceCallEvent(
//                                       selectedTitles),
//                                 );
//                               },
//                             )
//                           ],
//                         ),
//                       ],
//                     )),
//                     SizedBox(
//                       height: SizeConfig.blockSizeHorizontal! * 1,
//                     ),
//                     Row(children: [
//                       Flexible(
//                         flex: 7,
//                         child: Column(
//                           children: [
//                             Container(
//                               margin: EdgeInsets.symmetric(
//                                   vertical:
//                                       SizeConfig.blockSizeVertical! * 0.1),
//                               height: SizeConfig.blockSizeVertical! * 55,
//                               decoration: BoxDecoration(
//                                 color: AppColors.whiteColor,
//                                 //  color: AppColors.orangecolor,
//                                 borderRadius: BorderRadius.circular(20),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.2),
//                                     spreadRadius: 2,
//                                     blurRadius: 5,
//                                   ),
//                                 ],
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.only(
//                                     top: SizeConfig.blockSizeHorizontal! * 3,
//                                     left: SizeConfig.blockSizeHorizontal! * 4,
//                                     right: SizeConfig.blockSizeHorizontal! * 4,
//                                     bottom: SizeConfig.blockSizeVertical! * 3),
//                                 child: SingleChildScrollView(
//                                   child: Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           CustomText(
//                                             text: 'BASIC INFO',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.2,
//                                             color: AppColors.blackcolors,
//                                             weight: FontWeight.w700,
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 2,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 2,
//                                       ),
//                                       Divider(
//                                         thickness:
//                                             SizeConfig.blockSizeVertical! * 0.3,
//                                         color: AppColors.dividergrey,
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 2,
//                                       ),
//                                       Row(
//                                         children: [
//                                           Expanded(
//                                             flex: 6,
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Row(
//                                                   children: [
//                                                     CustomText(
//                                                       text: 'FIRST NAME',
//                                                       size: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           1,
//                                                       weight: FontWeight.w400,
//                                                       color:
//                                                           AppColors.blackcolors,
//                                                     ),
//                                                     CustomText(
//                                                       text: "*",
//                                                       size: 20,
//                                                       weight: FontWeight.w500,
//                                                       color: AppColors.redColor,
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 SizedBox(
//                                                   height: SizeConfig
//                                                           .blockSizeVertical! *
//                                                       1,
//                                                 ),
//                                                 CustomTextfield(
//                                                   forNotesField: true,
//                                                   controller: bloc
//                                                       .mentorFirstNameController,
//                                                   maxLines: 1,
//                                                   validator: (value) {
//                                                     if (value != null &&
//                                                         value.isEmpty) {
//                                                       return "Please Enter First Name";
//                                                     }
//                                                   },
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 2,
//                                           ),
//                                           Expanded(
//                                             flex: 4,
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Row(
//                                                   children: [
//                                                     CustomText(
//                                                       text: 'LAST NAME',
//                                                       size: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           1,
//                                                       weight: FontWeight.w400,
//                                                       color:
//                                                           AppColors.blackcolors,
//                                                     ),
//                                                     CustomText(
//                                                       text: "*",
//                                                       size: 20,
//                                                       weight: FontWeight.w500,
//                                                       color: AppColors.redColor,
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 SizedBox(
//                                                   height: SizeConfig
//                                                           .blockSizeVertical! *
//                                                       1,
//                                                 ),
//                                                 CustomTextfield(
//                                                   forNotesField: true,
//                                                   controller: bloc
//                                                       .mentorLastNameController,
//                                                   maxLines: 1,
//                                                   validator: (value) {
//                                                     if (value != null &&
//                                                         value.isEmpty) {
//                                                       return "Please Enter Last Name";
//                                                     }
//                                                   },
//                                                 ),
//                                               ],
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 2,
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               CustomText(
//                                                 text: 'Phone Number',
//                                                 size: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     1,
//                                                 weight: FontWeight.w400,
//                                                 color: AppColors.blackcolors,
//                                               ),
//                                               CustomText(
//                                                 text: "*",
//                                                 size: 20,
//                                                 weight: FontWeight.w500,
//                                                 color: AppColors.redColor,
//                                               ),
//                                             ],
//                                           ),
//                                           SizedBox(
//                                             height:
//                                                 SizeConfig.blockSizeVertical! *
//                                                     1,
//                                           ),
//                                           SingleChildScrollView(
//                                             child: Row(
//                                               children: [
//                                                 // Country Code TextField
//                                                 SizedBox(
//                                                   width: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       42,
//                                                   child: CustomTextfield(
//                                                     forNotesField: true,
//                                                     controller: bloc
//                                                         .mentorPhoneNumberController,
//                                                     keyboardType:
//                                                         TextInputType.number,
//                                                     inputFormatters: <TextInputFormatter>[
//                                                       FilteringTextInputFormatter
//                                                           .allow(
//                                                               RegExp(r'[0-9]')),
//                                                       LengthLimitingTextInputFormatter(
//                                                           10)
//                                                     ],
//                                                     textInputAction:
//                                                         TextInputAction.next,
//                                                     validator: (value) {
//                                                       if (value != null &&
//                                                           value.isEmpty) {
//                                                         return 'Enter the Phone Number';
//                                                       }
//                                                     },
//                                                     prefixIcon: CupertinoButton(
//                                                       padding:
//                                                           EdgeInsets.all(0),
//                                                       minSize: 2,
//                                                       onPressed: () {
//                                                         showCountryPicker(
//                                                           context: context,
//                                                           showPhoneCode: true,
//                                                           useSafeArea: false,
//                                                           countryListTheme:
//                                                               CountryListThemeData(
//                                                             flagSize: 25,
//                                                             backgroundColor:
//                                                                 Colors.white,
//                                                             textStyle:
//                                                                 const TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     color: Colors
//                                                                         .blueGrey),
//                                                             bottomSheetHeight:
//                                                                 SizeConfig
//                                                                         .blockSizeVertical! *
//                                                                     95, // Optional. Country list modal height
//                                                             //Optional. Sets the border radius for the bottomsheet.
//                                                             borderRadius:
//                                                                 const BorderRadius
//                                                                     .only(
//                                                               topLeft: Radius
//                                                                   .circular(
//                                                                       20.0),
//                                                               topRight: Radius
//                                                                   .circular(
//                                                                       20.0),
//                                                             ),
//                                                             //Optional. Styles the search field.
//                                                             inputDecoration: InputDecoration(
//                                                                 labelText:
//                                                                     'Search',
//                                                                 hintText:
//                                                                     'Start typing to search',
//                                                                 prefixIcon:
//                                                                     const Icon(Icons
//                                                                         .search),
//                                                                 border:
//                                                                     reusableOutlineInputBorder),
//                                                           ),
//                                                           onSelect: (Country
//                                                               country) {
//                                                             setState(
//                                                               () {
//                                                                 bloc.defaultPhoneCode =
//                                                                     country
//                                                                         .phoneCode;
//                                                                 bloc.defaultCountryName =
//                                                                     country
//                                                                         .name;
//                                                                 bloc.defaultCountryLocale =
//                                                                     country
//                                                                         .countryCode;
//                                                               },
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: CustomText(
//                                                         text:
//                                                             "+${bloc.defaultPhoneCode}",
//                                                       ),
//                                                     ),
//                                                     hintText:
//                                                         "Company Phone Number",
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               CustomText(
//                                                 text: 'EMAIL',
//                                                 size: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     1,
//                                                 weight: FontWeight.w400,
//                                                 color: AppColors.blackcolors,
//                                               ),
//                                               CustomText(
//                                                 text: "*",
//                                                 size: 20,
//                                                 weight: FontWeight.w500,
//                                                 color: AppColors.redColor,
//                                               ),
//                                             ],
//                                           ),
//                                           SizedBox(
//                                             height:
//                                                 SizeConfig.blockSizeVertical! *
//                                                     1,
//                                           ),
//                                           CustomTextfield(
//                                             forNotesField: true,
//                                             controller:
//                                                 bloc.mentorEmailController,
//                                             maxLines: 1,
//                                             validator: (value) {
//                                               if (value!.isEmpty) {
//                                                 return 'Please enter your email';
//                                               } else if (!_isValidEmail(
//                                                   value)) {
//                                                 return 'Please enter a valid email';
//                                               }
//                                               return null;
//                                             },
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 2,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Row(children: [
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                     horizontal:
//                                         SizeConfig.blockSizeHorizontal! * 1.5,
//                                     vertical:
//                                         SizeConfig.blockSizeVertical! * 1.3),
//                                 decoration: BoxDecoration(
//                                   //    color: AppColors.black,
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
//                                 //   height: SizeConfig.blockSizeVertical! * 25,
//                                 //  width: SizeConfig.blockSizeHorizontal! * 28,
//                                 child: Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             CustomText(
//                                               text: 'Current Price /Session',
//                                               weight: FontWeight.w400,
//                                               color: AppColors.blackcolors,
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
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
//                                           width:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   2,
//                                         ),
//                                         SizedBox(
//                                           width:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   9,
//                                           child: CustomTextfield(
//                                             forNotesField: true,
//                                             controller: bloc
//                                                 .mentorCurrentPriceController,
//                                             keyboardType: TextInputType.number,
//                                             // validator: (value) {
//                                             //   if (value != null &&
//                                             //       value.isEmpty) {
//                                             //     return "Please Enter  Current Price Per Session";
//                                             //   }
//                                             // },
//                                             inputFormatters: <TextInputFormatter>[
//                                               FilteringTextInputFormatter.allow(
//                                                   RegExp(r'[0-9]')),
//                                               LengthLimitingTextInputFormatter(
//                                                   5)
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: SizeConfig.blockSizeHorizontal! * 1,
//                               ),
//                               Container(
//                                 margin: EdgeInsets.symmetric(
//                                     vertical:
//                                         SizeConfig.blockSizeHorizontal! * 3),
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal:
//                                       SizeConfig.blockSizeHorizontal! * 1.2,
//                                   vertical:
//                                       SizeConfig.blockSizeHorizontal! * 1.3,
//                                 ),
//                                 height: SizeConfig.blockSizeVertical! * 25,
//                                 width: SizeConfig.blockSizeHorizontal! * 22,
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
//                                 child: StreamBuilder<QuerySnapshot<Object?>>(
//                                   stream: bloc.mentorTrainingStream,
//                                   builder: (context, snapshot) {
//                                     if (!snapshot.hasData ||
//                                         snapshot.connectionState ==
//                                             ConnectionState.waiting) {
//                                       return Center(
//                                           child: CircularProgressIndicator());
//                                     }
//                                     List<MentorTrainingModel>
//                                         mentorTrainingList = [];

//                                     for (var i = 0;
//                                         i < snapshot.data!.docs.length;
//                                         i++) {
//                                       MentorTrainingModel mentorTrainingModel =
//                                           MentorTrainingModel.fromJson(
//                                               snapshot.data!.docs[i].data()
//                                                   as Map<String, dynamic>);

//                                       mentorTrainingModel.docId =
//                                           snapshot.data!.docs[i].id;

//                                       mentorTrainingList
//                                           .add(mentorTrainingModel);
//                                     }

//                                     return SingleChildScrollView(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           CustomText(
//                                             text: "Training Modules",
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.5,
//                                             weight: FontWeight.bold,
//                                             color: AppColors.blackcolors,
//                                           ),
//                                           SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   2),
//                                           GestureDetector(
//                                             onTap: () {
//                                               _openBottomSheet(
//                                                   mentorTrainingList);
//                                             },
//                                             child: Container(
//                                               padding: EdgeInsets.symmetric(
//                                                   horizontal: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       2),
//                                               decoration: BoxDecoration(
//                                                 borderRadius:
//                                                     BorderRadius.circular(10),
//                                                 border: Border.all(
//                                                     color: Colors.grey,
//                                                     width: 1),
//                                               ),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                 children: [
//                                                   Text(
//                                                     "Select Training Modules",
//                                                     style: TextStyle(
//                                                       fontSize: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           1.2,
//                                                       color: Colors.black54,
//                                                     ),
//                                                   ),
//                                                   Icon(
//                                                     Icons.arrow_drop_down,
//                                                     color: Colors.black54,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           Wrap(
//                                             spacing: 6.0,
//                                             runSpacing: 6.0,
//                                             children:
//                                                 selectedTitles.map((title) {
//                                               return Chip(
//                                                 label: Text(title),
//                                                 onDeleted: () {
//                                                   setState(() {
//                                                     selectedTitles
//                                                         .remove(title);
//                                                   });
//                                                 },
//                                               );
//                                             }).toList(),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ]),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Container(
//                             margin: EdgeInsets.all(
//                                 SizeConfig.blockSizeHorizontal! * 1.4),
//                             padding: EdgeInsets.all(
//                                 SizeConfig.blockSizeHorizontal! * 1.4),
//                             height: SizeConfig.blockSizeHorizontal! * 55,
//                             width: SizeConfig.blockSizeHorizontal! * 35,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(20),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.2),
//                                   spreadRadius: 2,
//                                   blurRadius: 5,
//                                 ),
//                               ],
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Row(
//                                   children: [
//                                     CustomText(
//                                       text: 'Assign Courses',
//                                       size:
//                                           SizeConfig.blockSizeHorizontal! * 1.2,
//                                       weight: FontWeight.w700,
//                                     ),
//                                     CustomText(
//                                       text: "*",
//                                       size: 20,
//                                       weight: FontWeight.w500,
//                                       color: AppColors.redColor,
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: SizeConfig.blockSizeHorizontal! * 2.2,
//                                 ),
//                                 Expanded(
//                                   child:
//                                       _buildSwitchTileAddNewMentor(), // Call your modified function
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       )
//                     ]),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildSwitchTileAddNewMentor() {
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
//                               bloc.selectedCourses
//                                   .add(snapshot.data!.docs[index].id);
//                             } else {
//                               bloc.selectedCourses
//                                   .remove(snapshot.data!.docs[index].id);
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





// }
