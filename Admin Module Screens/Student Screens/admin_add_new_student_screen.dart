// ignore_for_file: unnecessary_to_list_in_spreads

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/Student%20Models/add_new_student_model.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:northgateapp/widgets/custom_textfield.dart';
import '../../../Bloc/Admin Module Screens/Admin Add New Student/bloc/admin_add_new_student_screen_bloc.dart';
import '../../../Constants/utilities.dart';
import '../../../Models/Mentor Models/mentor_listing_model.dart';
import '../../../Models/Student Models/add_new_student_model.dart';
import '../../../Models/UI Models/enrollment_model.dart';
import '../../../Models/course_model.dart';
import '../../../Services/apiServices.dart';

// class AdminAddNewStudentScreen extends StatefulWidget {
//   final AddAndEditStudentModel? addNewStudentModel;
//   final String? documentId;
//   final List<Map<String, String>> mockData;
//   // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   AdminAddNewStudentScreen(
//       {super.key,
//       this.addNewStudentModel,
//       this.documentId,
//       required this.mockData});

//   @override
//   State<AdminAddNewStudentScreen> createState() =>
//       _AdminAddNewStudentScreenState();
// }

// class _AdminAddNewStudentScreenState extends State<AdminAddNewStudentScreen> {
//   List<DropdownMenuItem<MentorListingModel>> mentorDropdownItems = [];

//   // Example course and mentor dropdown values
//   final List<String> courses = ['Student 1', 'Student 2'];
//   final List<String> mentors = ['Dinesh Kumar', 'Mathun Kumar'];
//   String? studentFirstNameError;
//   String? studentLastNameError;
//   String? studentPhoneNumberError;
//   String? studentEmailIdError;
//   String? studentDriveLinkError;
//   String? studentGraduationYearError;
//   String? parentFirstNameError;
//   String? parentLastError;
//   String? parentPhoneNumberError;
//   String? parentEmailIdError;

//   String getMentorListAsString({required List<String> mentorList}) {
//     String mentors = "";
//     try {
//       for (var i = 0; i < mentorList.length; i++) {
//         if (i == 0) {
//           mentors = mentorList[i];
//         } else {
//           mentors = mentorList[i];
//         }
//       }
//     } catch (e) {
//       throw Exception('Error: $e');
//     }
//     return mentors;
//   }

//   //Validator for e mail
//   bool _isValidEmail(String email) {
//     // Simple email validation using a regular expression.
//     // Customize the regex pattern as per your specific email format requirements.
//     final RegExp regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return regex.hasMatch(email);
//   }

//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderSide: const BorderSide(color: AppColors.drivelink, width: 2),
//     borderRadius: BorderRadius.circular(7),
//   );

//   late AdminAddNewStudentScreenBloc bloc;
//   @override
//   void initState() {
//     bloc = AdminAddNewStudentScreenBloc()
//       ..add(AdminAddNewStudentScreenInitialEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(body: LayoutBuilder(builder: (context, constraints) {
//       return BlocListener<AdminAddNewStudentScreenBloc,
//           AdminAddNewStudentScreenState>(
//         bloc: bloc,
//         listener: (context, state) {
//           if (state is AdminAddNewStudentScreenServiceCallSuccessState) {
//             EasyLoading.showSuccess('Student Added Succesfully');
//             Navigator.of(context).pushNamed(
//               Routes.adminStudentListingScreen,
//             );
//           } else if (state is AdminAddNewStudentScreenServiceCallErrorState) {
//             EasyLoading.showError('Error: Please enter the Student correctly');
//           }
//         },
//         child: BlocBuilder<AdminAddNewStudentScreenBloc,
//             AdminAddNewStudentScreenState>(
//           bloc: bloc,
//           builder: (context, state) {
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                     top: SizeConfig.blockSizeVertical! * 2.7,
//                     left: SizeConfig.blockSizeVertical! * 4,
//                     right: SizeConfig.blockSizeVertical! * 4,
//                     bottom: SizeConfig.blockSizeVertical! * 2),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                         child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         CustomText(
//                           text: 'Add New Student',
//                           weight: FontWeight.w700,
//                           size: SizeConfig.blockSizeHorizontal! * 2.2,
//                           color: AppColors.buttonviolet,
//                         ),
//                         Row(
//                           children: [
//                             CupertinoButton(
//                               padding: const EdgeInsets.all(0),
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
//                                   Routes.adminStudentListingScreen,
//                                 );
//                               },
//                             ),
//                             SizedBox(
//                               width: SizeConfig.blockSizeHorizontal! * 1,
//                             ),
//                             CupertinoButton(
//                                 minSize: 1,
//                                 color: AppColors.bluebuttoncolor,
//                                 child: CustomText(
//                                   text: 'Send Invite',
//                                   size: SizeConfig.blockSizeHorizontal! * 1,
//                                   weight: FontWeight.w700,
//                                   color: AppColors.whiteColor,
//                                 ),
//                                 onPressed: () {
//                                   if (bloc.studentFirstNameController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.studentLastNameController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.studentPhoneNumberController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.studentEmailController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.studentGraduationYearController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.studentGraduationYearController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.parentFirstNameController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.parentLastNameController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.parentPhoneNumberController.text
//                                           .trim()
//                                           .isEmpty ||
//                                       bloc.parentEmailIdController.text
//                                           .trim()
//                                           .isEmpty) {
//                                     showToast(
//                                         "Please fill all required fields");
//                                     return;
//                                   }
//                                   EasyLoading.show(status: "Loading");
//                                   bloc.add(
//                                       AdminAddNewStudentScreenServiceCallEvent());
//                                 }),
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
//                         child: Container(
//                           margin: EdgeInsets.only(
//                               top: SizeConfig.blockSizeHorizontal! * 2),
//                           height: SizeConfig.blockSizeVertical! * 87,
//                           // color: AppColors.whiteColor,
//                           decoration: BoxDecoration(
//                             color: AppColors.whiteColor,
//                             borderRadius: BorderRadius.circular(20),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                               ),
//                             ],
//                           ),
//                           child: Padding(
//                             padding: EdgeInsets.only(
//                                 top: SizeConfig.blockSizeHorizontal! * 1,
//                                 left: SizeConfig.blockSizeHorizontal! * 4,
//                                 right: SizeConfig.blockSizeHorizontal! * 4,
//                                 bottom: SizeConfig.blockSizeVertical! * 2),
//                             child: SingleChildScrollView(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       CustomText(
//                                         text: 'BASIC INFO',
//                                         size: SizeConfig.blockSizeHorizontal! *
//                                             1.2,
//                                         color: AppColors.blackcolors,
//                                         weight: FontWeight.w700,
//                                       ),
//                                       SizedBox(
//                                         width:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       // Padding(
//                                       //   padding: const EdgeInsets.all(0),
//                                       //   child: CupertinoButton(
//                                       //     padding: const EdgeInsets.all(0),
//                                       //     child: Container(
//                                       //       padding: EdgeInsets.symmetric(
//                                       //           horizontal: SizeConfig
//                                       //                 .blockSizeHorizontal! *
//                                       //               2,
//                                       //           vertical: SizeConfig
//                                       //                   .blockSizeHorizontal! *
//                                       //               0.5),
//                                       //       decoration: BoxDecoration(
//                                       //         border: Border.all(
//                                       //           color: const Color.fromARGB(255, 2, 3, 4),
//                                       //           width: 2,
//                                       //         ),
//                                       //         borderRadius:
//                                       //             BorderRadius.circular(8),
//                                       //       ),
//                                       //       child: CustomText(
//                                       //         text: 'Edit',
//                                       //         size: SizeConfig
//                                       //                 .blockSizeHorizontal! *
//                                       //             1.3,
//                                       //         weight: FontWeight.w400,
//                                       //         color: AppColors.blackcolors,
//                                       //       ),
//                                       //     ),
//                                       //     onPressed: () {
//                                       //       //               Navigator.push(
//                                       //       //   context,
//                                       //       //   MaterialPageRoute(builder: (context) => MentorPerformenceFeedback()),
//                                       //       // );
//                                       //     },
//                                       //   ),
//                                       // )
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Divider(
//                                     thickness:
//                                         SizeConfig.blockSizeVertical! * 0.3,
//                                     color: AppColors.dividergrey,
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         flex: 6,
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'FIRST NAME',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller: bloc
//                                                   .studentFirstNameController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the First Name.';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       Expanded(
//                                         flex: 4,
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'LAST NAME',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller: bloc
//                                                   .studentLastNameController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Last Name.';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         child: Column(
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
//                                             Row(
//                                               children: [
//                                                 SizedBox(
//                                                   width: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       20,
//                                                   child: CustomTextfield(
//                                                     textCapitalization:
//                                                         TextCapitalization
//                                                             .characters,
//                                                     forNotesField: true,
//                                                     keyboardType:
//                                                         TextInputType.number,
//                                                     inputFormatters: <TextInputFormatter>[
//                                                       FilteringTextInputFormatter
//                                                           .allow(
//                                                               RegExp(r'[0-9]')),
//                                                       LengthLimitingTextInputFormatter(
//                                                           10)
//                                                     ],
//                                                     controller: bloc
//                                                         .studentPhoneNumberController,
//                                                     validator: (value) {
//                                                       if (value != null &&
//                                                           value.isEmpty) {
//                                                         return 'Enter the Phone Number.';
//                                                       }
//                                                     },
//                                                     textInputAction:
//                                                         TextInputAction.next,
//                                                     prefixIcon: CupertinoButton(
//                                                       padding:
//                                                           const EdgeInsets.all(
//                                                               0),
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
//                                                     hintText: "Phone Number",
//                                                     // validator: (userName) {
//                                                     //   if (userName != null &&
//                                                     //       userName.isEmpty) {
//                                                     //     //  return 'Enter Company Phone Number';
//                                                     //   } else {
//                                                     //     return null;
//                                                     //   }
//                                                     // },
//                                                   ),
//                                                 ),

//                                                 // SizedBox(width: SizeConfig.blockSizeHorizontal! * 2),

//                                                 // Expanded(
//                                                 //   child: TextField(
//                                                 //     controller: bloc.studentPhoneNumberController,
//                                                 //     maxLines: 1,
//                                                 //     decoration: InputDecoration(
//                                                 //       hintText: 'Enter phone number',
//                                                 //       border: reusableOutlineInputBorder,
//                                                 //       enabledBorder: reusableOutlineInputBorder,
//                                                 //       focusedBorder: reusableOutlineInputBorder,
//                                                 //       contentPadding: EdgeInsets.symmetric(vertical: 15.0),
//                                                 //     ),
//                                                 //   ),
//                                                 // ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'EMAIL',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller:
//                                                   bloc.studentEmailController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value!.isEmpty) {
//                                                   return 'Please enter your email';
//                                                 } else if (!_isValidEmail(
//                                                     value)) {
//                                                   return 'Please enter a valid email';
//                                                 }
//                                                 return null;
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             CustomText(
//                                               text: 'Graduation Year',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1,
//                                               weight: FontWeight.w400,
//                                               color: AppColors.blackcolors,
//                                             ),
//                                             SizedBox(
//                                               height: SizeConfig
//                                                       .blockSizeVertical! *
//                                                   1,
//                                             ),
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller: bloc
//                                                   .studentGraduationYearController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Graduation Year';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'Drive Link',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller: bloc
//                                                   .studentDriveLinkController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Drive Link';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   CustomText(
//                                     text: 'Parent Info',
//                                     size: SizeConfig.blockSizeHorizontal! * 1.2,
//                                     color: AppColors.blackcolors,
//                                     weight: FontWeight.w700,
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Row(
//                                     children: [
//                                       Expanded(
//                                         flex: 6,
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'FIRST NAME',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller: bloc
//                                                   .parentFirstNameController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Parent Name.';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         width:
//                                             SizeConfig.blockSizeHorizontal! * 2,
//                                       ),
//                                       Expanded(
//                                         flex: 4,
//                                         child: Column(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 CustomText(
//                                                   text: 'LAST NAME',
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
//                                             CustomTextfield(
//                                               forNotesField: true,
//                                               controller:
//                                                   bloc.parentLastNameController,
//                                               maxLines: 1,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Last Name.';
//                                                 }
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           CustomText(
//                                             text: 'Phone Number',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                             weight: FontWeight.w400,
//                                             color: AppColors.blackcolors,
//                                           ),
//                                           CustomText(
//                                             text: "*",
//                                             size: 20,
//                                             weight: FontWeight.w500,
//                                             color: AppColors.redColor,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 1,
//                                       ),
//                                       SingleChildScrollView(
//                                         child: Row(
//                                           children: [
//                                             // Country Code TextField
//                                             SizedBox(
//                                               width: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   42,
//                                               child: CustomTextfield(
//                                                 forNotesField: true,
//                                                 controller: bloc
//                                                     .parentPhoneNumberController,
//                                                 keyboardType:
//                                                     TextInputType.number,
//                                                 inputFormatters: <TextInputFormatter>[
//                                                   FilteringTextInputFormatter
//                                                       .allow(RegExp(r'[0-9]')),
//                                                   LengthLimitingTextInputFormatter(
//                                                       10)
//                                                 ],
//                                                 textInputAction:
//                                                     TextInputAction.next,
//                                                 validator: (value) {
//                                                   if (value != null &&
//                                                       value.isEmpty) {
//                                                     return 'Enter the Parent Phone Number';
//                                                   }
//                                                 },
//                                                 prefixIcon: CupertinoButton(
//                                                   padding:
//                                                       const EdgeInsets.all(0),
//                                                   minSize: 2,
//                                                   onPressed: () {
//                                                     showCountryPicker(
//                                                       context: context,
//                                                       showPhoneCode: true,
//                                                       useSafeArea: false,
//                                                       countryListTheme:
//                                                           CountryListThemeData(
//                                                         flagSize: 25,
//                                                         backgroundColor:
//                                                             Colors.white,
//                                                         textStyle:
//                                                             const TextStyle(
//                                                                 fontSize: 16,
//                                                                 color: Colors
//                                                                     .blueGrey),
//                                                         bottomSheetHeight: SizeConfig
//                                                                 .blockSizeVertical! *
//                                                             95, // Optional. Country list modal height
//                                                         //Optional. Sets the border radius for the bottomsheet.
//                                                         borderRadius:
//                                                             const BorderRadius
//                                                                 .only(
//                                                           topLeft:
//                                                               Radius.circular(
//                                                                   20.0),
//                                                           topRight:
//                                                               Radius.circular(
//                                                                   20.0),
//                                                         ),
//                                                         //Optional. Styles the search field.
//                                                         inputDecoration: InputDecoration(
//                                                             labelText: 'Search',
//                                                             hintText:
//                                                                 'Start typing to search',
//                                                             prefixIcon:
//                                                                 const Icon(Icons
//                                                                     .search),
//                                                             border:
//                                                                 reusableOutlineInputBorder),
//                                                       ),
//                                                       onSelect:
//                                                           (Country country) {
//                                                         setState(
//                                                           () {
//                                                             bloc.defaultPhoneCodeParent =
//                                                                 country
//                                                                     .phoneCode;
//                                                             bloc.defaultCountryNameParent =
//                                                                 country.name;
//                                                             bloc.defaultCountryLocaleParent =
//                                                                 country
//                                                                     .countryCode;
//                                                           },
//                                                         );
//                                                       },
//                                                     );
//                                                   },
//                                                   child: CustomText(
//                                                     text:
//                                                         "+${bloc.defaultPhoneCodeParent}",
//                                                   ),
//                                                 ),
//                                                 hintText: "Phone Number",
//                                               ),
//                                             ),
//                                             // SizedBox(width: SizeConfig.blockSizeHorizontal! * 2),

//                                             // Expanded(
//                                             //   child: TextField(
//                                             //     controller: bloc.mentorPhoneNumberController,
//                                             //     maxLines: 1,
//                                             //     decoration: InputDecoration(
//                                             //       hintText: 'Enter phone number',
//                                             //       border: reusableOutlineInputBorder,
//                                             //       enabledBorder: reusableOutlineInputBorder,
//                                             //       focusedBorder: reusableOutlineInputBorder,
//                                             //       contentPadding: EdgeInsets.symmetric(vertical: 15.0),
//                                             //     ),
//                                             //   ),
//                                             // ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 2,
//                                   ),
//                                   Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           CustomText(
//                                             text: 'EMAIL',
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                             weight: FontWeight.w400,
//                                             color: AppColors.blackcolors,
//                                           ),
//                                           CustomText(
//                                             text: "*",
//                                             size: 20,
//                                             weight: FontWeight.w500,
//                                             color: AppColors.redColor,
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeVertical! * 1,
//                                       ),
//                                       CustomTextfield(
//                                         forNotesField: true,
//                                         controller:
//                                             bloc.parentEmailIdController,
//                                         maxLines: 1,
//                                         validator: (value) {
//                                           if (value!.isEmpty) {
//                                             return 'Please enter your email';
//                                           } else if (!_isValidEmail(value)) {
//                                             return 'Please enter a valid email';
//                                           }
//                                           return null;
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           courseAndMentorSelectionWidget(),

//                           // Enrolment Summary Table
//                           Container(
//                             margin: const EdgeInsets.all(16.0),
//                             padding: const EdgeInsets.all(16.0),
//                             height: SizeConfig.blockSizeHorizontal! * 30,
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
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 CustomText(
//                                   text: 'Course Enrolment Summary',
//                                   size: SizeConfig.blockSizeHorizontal! * 1.2,
//                                   weight: FontWeight.w700,
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Table(
//                                   border: TableBorder(
//                                     horizontalInside: BorderSide(
//                                       width: 1,
//                                       color: Colors.grey.shade300,
//                                     ),
//                                     verticalInside: BorderSide(
//                                       width: 1,
//                                       color: Colors.grey.shade300,
//                                     ),
//                                   ),
//                                   children: [
//                                     // Table Headers
//                                     TableRow(
//                                       children: [
//                                         TableCell(
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Course',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                         TableCell(
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Mentor',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                         TableCell(
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'No of sessions',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     // Display enrolments
//                                     ...bloc.enrolments.map((enrolment) {
//                                       return TableRow(
//                                         children: [
//                                           TableCell(
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.all(8.0),
//                                               child: CustomText(
//                                                 text: enrolment.courseName,
//                                                 size: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     1.1,
//                                                 weight: FontWeight.w400,
//                                               ),
//                                             ),
//                                           ),
//                                           TableCell(
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.all(8.0),
//                                               child: CustomText(
//                                                 text: enrolment.mentorName,
//                                                 size: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     1.1,
//                                                 weight: FontWeight.w400,
//                                               ),
//                                             ),
//                                           ),
//                                           TableCell(
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.all(8.0),
//                                               child: CustomText(
//                                                 text: enrolment
//                                                     .courseSessionCount
//                                                     .toString(),
//                                                 size: SizeConfig
//                                                         .blockSizeHorizontal! *
//                                                     1.1,
//                                                 weight: FontWeight.w400,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       );
//                                     }).toList(),
//                                   ],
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
//       );
//     }));
//   }

//   Widget courseAndMentorSelectionWidget() {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: SizeConfig.blockSizeHorizontal! * 1.2,
//       ),
//       height: SizeConfig.blockSizeVertical! * 25,
//       width: SizeConfig.blockSizeHorizontal! * 35,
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
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                   child: DropdownButtonFormField<CourseModel?>(
//                 decoration: const InputDecoration(
//                   hintText: 'Select Course',
//                   border:
//                       OutlineInputBorder(), // Add borders as per your styling
//                 ),
//                 items: bloc.courseDropDownItems, // The list of dropdown items
//                 onChanged: (value) {
//                   // Handle course selection logic
//                   setState(() {
//                     bloc.selectedCourse =
//                         value; // Assign the selected course value
//                   });
//                 },
//                 value: bloc.selectedCourse, // Preselected value (if any)
//               )),
//               SizedBox(width: SizeConfig.blockSizeHorizontal! * 0.8),
//               Expanded(
//                 child: TextField(
//                   controller: bloc.sessionCountController,
//                   textCapitalization: TextCapitalization.characters,
//                   keyboardType: TextInputType.number,
//                   inputFormatters: <TextInputFormatter>[
//                     FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
//                     LengthLimitingTextInputFormatter(10),
//                   ],
//                   decoration: InputDecoration(
//                     hintText: 'Enter Sessions',
//                     border: reusableOutlineInputBorder,
//                     enabledBorder: reusableOutlineInputBorder,
//                     focusedBorder: reusableOutlineInputBorder,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           bloc.selectedCourse != null
//               ? Row(
//                   children: [
//                     Visibility(
//                       visible: bloc.selectedCourse != null,
//                       child: Expanded(
//                         child: FutureBuilder(
//                           future: Apiservices().getMentorsOfACourse(
//                               courseId: bloc.selectedCourse!
//                                   .docId!), // Fetching mentor data from the API
//                           builder: (context, snapshot) {
//                             if (!snapshot.hasData ||
//                                 snapshot.connectionState ==
//                                     ConnectionState.waiting) {
//                               return const Center(
//                                   child: CircularProgressIndicator());
//                             }
//                             // Initialize the list of mentors
//                             if (mentorDropdownItems.isNotEmpty) {
//                               mentorDropdownItems.clear();
//                             }

//                             // Use a for loop to create DropdownMenuItems from the mentor list
//                             for (var i = 0;
//                                 i < snapshot.data!.model!.length;
//                                 i++) {
//                               var coursesMentorName = snapshot.data!.model![i];
//                               mentorDropdownItems.insert(
//                                 i,
//                                 DropdownMenuItem<MentorListingModel>(
//                                   value:
//                                       coursesMentorName, // Use the actual mentor model as the value
//                                   child: Text(
//                                       "${coursesMentorName.firstName} ${coursesMentorName.lastName}"), // Display mentor's name
//                                 ),
//                               );
//                             }

//                             // Change DropdownButtonFormField to expect GetMentorsOfCoursesListingModel instead of String
//                             return DropdownButtonFormField<MentorListingModel>(
//                               decoration: InputDecoration(
//                                 hintText: 'Select Mentor',
//                                 hintStyle: TextStyle(
//                                   fontSize: SizeConfig.blockSizeHorizontal! * 1,
//                                 ),
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                               items:
//                                   mentorDropdownItems, // Use the list of dropdown items created by the for loop
//                               onChanged: (value) {
//                                 bloc.selectedMentor = value;
//                               },
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: SizeConfig.blockSizeHorizontal! * 0.8),
//                     Expanded(
//                       child: CupertinoButton(
//                         color: AppColors.bluebuttoncolor,
//                         child: CustomText(
//                           text: 'Add to Enrolment',
//                           size: SizeConfig.blockSizeHorizontal! * 1,
//                           weight: FontWeight.w700,
//                           color: AppColors.whiteColor,
//                         ),
//                         onPressed: () {
//                           if (bloc.selectedCourse != null &&
//                               bloc.selectedMentor != null &&
//                               bloc.sessionCountController.text.isNotEmpty) {
//                             setState(() {
//                               EnrollMentModel enrollMentModel = EnrollMentModel(
//                                   courseName: bloc.selectedCourse!.title!,
//                                   courseId: bloc.selectedCourse!.docId!,
//                                   courseSessionCount: int.parse(
//                                       bloc.sessionCountController.text.trim()),
//                                   mentorName: bloc.selectedMentor!.firstName!,
//                                   mentorId: bloc.selectedMentor!.id);

//                               bloc.enrolments.add(enrollMentModel);

//                               bloc.selectedCourse = null;
//                               bloc.selectedMentor = null;
//                               bloc.sessionCountController.clear();
//                             });
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 )
//               : const SizedBox()
//         ],
//       ),
//     );
//   }
// }
