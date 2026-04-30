// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unused_field, unused_element

// import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/Student%20Models/student_details_model.dart';
// import 'package:northgateapp/Models/course_model.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:northgateapp/widgets/custom_textfield.dart';
import '../../../Bloc/Admin Module Screens/Student Info Screen/bloc/admin_view_student_info_screen_bloc.dart';
import '../../../Bloc/Admin Module Screens/Student Info Screen/bloc/admin_view_student_info_screen_state.dart';
import '../Admin Alert Dialog/admin_alert_dialog.dart';

// class AdminViewStudentEditScreen extends StatefulWidget {
//   final String studentDocID;
//   const AdminViewStudentEditScreen({super.key, required this.studentDocID});

//   @override
//   State<AdminViewStudentEditScreen> createState() =>
//       _AdminViewStudentEditScreenState();
// }

// class _AdminViewStudentEditScreenState
//     extends State<AdminViewStudentEditScreen> {
//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderSide: BorderSide(color: AppColors.drivelink, width: 2),
//     borderRadius: BorderRadius.circular(7),
//   );

//   String? _selectedOption; // To store the selected value

//   String? studentPhoneNumberError;
//   late AdminViewStudentInfoScreenBloc bloc;
//   //phone number country code
//   String defaultCountryName = "India";
//   String defaultPhoneCode = "91";
//   String defaultCountryLocale = "IN";
//   String defaultCountryNameParent = "India";
//   String defaultPhoneCodeParent = "91";
//   String defaultCountryLocaleParent = "IN";
//   //Validator for e mail
//   bool _isValidEmail(String email) {
//     // Simple email validation using a regular expression.
//     // Customize the regex pattern as per your specific email format requirements.
//     final RegExp regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
//     return regex.hasMatch(email);
//   }

//   final TextEditingController studentPhoneNumberController =
//       TextEditingController();

//   // Track the selected option
//   bool isYesSelected = false;
//   bool isNoSelected = false;

//   String statusCheck = 'Ongoing';
//   @override
//   void initState() {
//     bloc = AdminViewStudentInfoScreenBloc(studentDocId: widget.studentDocID)
//       ..add(AdminViewStudentInfoScreenInitialServiceEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return BlocListener<AdminViewStudentInfoScreenBloc,
//         AdminViewStudentInfoScreenState>(
//       bloc: bloc,
//       listener: (context, state) {
//         if (state is AdminViewStudentUpdateStudentSuccessState) {
//           EasyLoading.showSuccess("Student Updated Successfully");
//           Navigator.pop(context);
//         }
//       },
//       child: BlocBuilder<AdminViewStudentInfoScreenBloc,
//           AdminViewStudentInfoScreenState>(
//         bloc: bloc,
//         builder: (context, state) {
//           return Scaffold(body: LayoutBuilder(builder: (context, constraints) {
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                     top: SizeConfig.blockSizeVertical! * 4,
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
//                           text: 'Student Info',
//                           weight: FontWeight.w700,
//                           size: SizeConfig.blockSizeHorizontal! * 2.2,
//                           color: AppColors.grey,
//                         ),
//                         Padding(
//                           padding: EdgeInsets.all(0),
//                           child: CupertinoButton(
//                               minSize: 1,
//                               color: AppColors.bluebuttoncolor,
//                               child: CustomText(
//                                 text: 'Update',
//                                 size: SizeConfig.blockSizeHorizontal! * 1,
//                                 weight: FontWeight.w700,
//                                 color: AppColors.whiteColor,
//                               ),
//                               onPressed: () {
//                                 // Navigator.of(context).pushNamed(
//                                 //   Routes.adminStudentListingScreen,
//                                 // );
//                                 // EasyLoading.show(status: "Loading");
//                                 bloc.add(
//                                     AdminViewStudentInfoScreenUpdateStudentEvent());
//                                 // showDialog(
//                                 //   context: context,
//                                 //   builder: (BuildContext context) {
//                                 //     return EditingEnrolledCourse();
//                                 //   },
//                                 // );
//                               }),
//                         )
//                       ],
//                     )),
//                     SizedBox(
//                       height: SizeConfig.blockSizeHorizontal! * 1,
//                     ),
//                     Row(children: [
//                       Flexible(
//                         flex: 7,
//                         child: Container(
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
//                                               controller: bloc.firstName,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the First Name.';
//                                                 }
//                                               },
//                                             )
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
//                                               keyboardType: TextInputType.text,
//                                               makeCaps: true,
//                                               forNotesField: true,
//                                               controller: bloc.lastName,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Last Name.';
//                                                 }
//                                               },
//                                             )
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
//                                                   50,
//                                               child: CustomTextfield(
//                                                 forNotesField: true,
//                                                 controller: bloc.phoneNumber,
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
//                                                     return 'Enter Phone Number';
//                                                   }
//                                                 },
//                                                 prefixIcon: CupertinoButton(
//                                                   padding: EdgeInsets.all(0),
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
//                                                             bloc.phoneCode =
//                                                                 country
//                                                                     .phoneCode;
//                                                             bloc.country =
//                                                                 country.name;
//                                                             bloc.countryLocale =
//                                                                 country
//                                                                     .countryCode;
//                                                           },
//                                                         );
//                                                       },
//                                                     );
//                                                   },
//                                                   child: CustomText(
//                                                     text: "+${bloc.phoneCode}",
//                                                   ),
//                                                 ),
//                                                 hintText:
//                                                     "Company Phone Number",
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
//                                       SizedBox(
//                                         height:
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 1.5,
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
//                                             controller: bloc.emailId,
//                                             validator: (value) {
//                                               if (value!.isEmpty) {
//                                                 return 'Please enter your email';
//                                               } else if (!_isValidEmail(
//                                                   value)) {
//                                                 return 'Please enter a valid email';
//                                               }
//                                               return null;
//                                             },
//                                           )
//                                         ],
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
//                                               controller: bloc.graduationYear,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Graduation Year';
//                                                 }
//                                               },
//                                             )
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
//                                               controller: bloc.driveLink,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the Drive Link';
//                                                 }
//                                               },
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(
//                                     height: SizeConfig.blockSizeVertical! * 1,
//                                   ),
//                                   // Column(
//                                   //   crossAxisAlignment:
//                                   //       CrossAxisAlignment.start,
//                                   //   children: [
//                                   //     Row(
//                                   //       children: [
//                                   //         CustomText(
//                                   //           text: 'Alumini',
//                                   //           size: SizeConfig
//                                   //                   .blockSizeHorizontal! *
//                                   //               1,
//                                   //           weight: FontWeight.w400,
//                                   //           color: AppColors.blackcolors,
//                                   //         ),
//                                   //         SizedBox(
//                                   //             width: SizeConfig
//                                   //                     .blockSizeHorizontal! *
//                                   //                 2),
//                                   //         // Yes Radio Button
//                                   //         Row(
//                                   //           children: [
//                                   //             Radio<String>(
//                                   //               value: 'Yes',
//                                   //               groupValue: _selectedOption,
//                                   //               onChanged: (value) {
//                                   //                 setState(() {
//                                   //                   _selectedOption = value;
//                                   //                 });
//                                   //               },
//                                   //             ),
//                                   //             Text('Yes'),
//                                   //           ],
//                                   //         ),
//                                   //         // No Radio Button
//                                   //         Row(
//                                   //           children: [
//                                   //             Radio<String>(
//                                   //               value: 'No',
//                                   //               groupValue: _selectedOption,
//                                   //               onChanged: (value) {
//                                   //                 setState(() {
//                                   //                   _selectedOption = value;
//                                   //                 });
//                                   //               },
//                                   //             ),
//                                   //             Text('No'),
//                                   //           ],
//                                   //         ),
//                                   //       ],
//                                   //     ),
//                                   //   ],
//                                   // ),
//                                   // SizedBox(
//                                   //   height: SizeConfig.blockSizeVertical! * 2,
//                                   // ),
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
//                                               controller: bloc.parentFirstName,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the  Parent First Name.';
//                                                 }
//                                               },
//                                             )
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
//                                               controller: bloc.parentLastName,
//                                               validator: (value) {
//                                                 if (value != null &&
//                                                     value.isEmpty) {
//                                                   return 'Please enter the  Parent Last Name.';
//                                                 }
//                                               },
//                                             )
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
//                                                   50,
//                                               child: CustomTextfield(
//                                                 forNotesField: true,
//                                                 controller:
//                                                     bloc.parentPhoneNumber,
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
//                                                     return 'Enter the Phone Number';
//                                                   }
//                                                 },
//                                                 prefixIcon: CupertinoButton(
//                                                   padding: EdgeInsets.all(0),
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
//                                                             bloc.parentPhonecode =
//                                                                 country
//                                                                     .phoneCode;
//                                                             bloc.parentCountry =
//                                                                 country.name;
//                                                             bloc.parentCountryLocale =
//                                                                 country
//                                                                     .countryCode;
//                                                           },
//                                                         );
//                                                       },
//                                                     );
//                                                   },
//                                                   child: CustomText(
//                                                     text:
//                                                         "+${bloc.parentPhonecode}",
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
//                                         controller: bloc.parentEmailId,
//                                         validator: (value) {
//                                           if (value!.isEmpty) {
//                                             return 'Please enter your email';
//                                           } else if (!_isValidEmail(value)) {
//                                             return 'Please enter a valid email';
//                                           }
//                                           return null;
//                                         },
//                                       )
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
//                           Container(
//                             margin: EdgeInsets.all(16.0),
//                             padding: EdgeInsets.all(16.0),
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
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     CustomText(
//                                       text: 'Course Enrolment Summary',
//                                       size:
//                                           SizeConfig.blockSizeHorizontal! * 1.2,
//                                       weight: FontWeight.w700,
//                                     ),
//                                     // CupertinoButton(
//                                     //   minSize: 1,
//                                     //   color: AppColors.bluebuttoncolor,
//                                     //   child: CustomText(
//                                     //     text: 'Add New Course',
//                                     //     size:
//                                     //         SizeConfig.blockSizeHorizontal! * 1,
//                                     //     weight: FontWeight.w700,
//                                     //     color: AppColors.whiteColor,
//                                     //   ),
//                                     //   onPressed: () {},
//                                     // ),
//                                   ],
//                                 ),
//                                 SizedBox(height: 16),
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
//                                     TableRow(
//                                       children: [
//                                         TableCell(
//                                           child: Padding(
//                                             padding: EdgeInsets.all(8.0),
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
//                                             padding: EdgeInsets.all(8.0),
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
//                                             padding: EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Progress',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                         TableCell(
//                                           child: Padding(
//                                             padding: EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Action',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                         TableCell(
//                                           child: Padding(
//                                             padding: EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Status',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     for (var course in bloc.courseDetails)
//                                       TableRow(
//                                         children: [
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: CustomText(
//                                                     text:
//                                                         course.courseName ?? '',
//                                                     maxLines: 2,
//                                                   ))),
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: CustomText(
//                                                     text:
//                                                         '${course.mentorNameFirstName} ${course.mentorNameLastName}',
//                                                     maxLines: 2,
//                                                   ))),
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: buildProgressIndicator(
//                                                       '${course.completedSessions ?? 0}/${course.sessions}'))),

//                                           TableCell(
//                                             child: Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                   horizontal: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   vertical: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                 children: [
//                                                   // Status Text
//                                                   Expanded(
//                                                     child: CustomText(
//                                                       text: course.status,
//                                                       maxLines: 2,
//                                                       size: SizeConfig
//                                                               .blockSizeHorizontal! *
//                                                           0.9,
//                                                     ),
//                                                   ),
//                                                   // Display the edit icon if the status is "ongoing"
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           // Action Column with text that determines whether to show the icon in the status column
//                                           TableCell(
//                                             child: Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                   horizontal: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1,
//                                                   vertical: SizeConfig
//                                                           .blockSizeHorizontal! *
//                                                       1),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 children: [
//                                                   // Empty container if status is not ongoing
//                                                   course.status == statusCheck
//                                                       ? IconButton(
//                                                           onPressed: () {
//                                                             showDialog(
//                                                               context: context,
//                                                               builder:
//                                                                   (BuildContext
//                                                                       context) {
//                                                                 return EditingEnrolledCourse(
//                                                                   studentDocID:
//                                                                       'Student',
//                                                                 ); // Show the dialog for editing
//                                                               },
//                                                             );
//                                                           },
//                                                           icon: Icon(
//                                                             Icons
//                                                                 .edit, // Edit icon when status is ongoing
//                                                             color: AppColors
//                                                                 .bluebuttoncolor,
//                                                           ),
//                                                         )
//                                                       : Icon(
//                                                           Icons
//                                                               .edit, // Edit icon when status is ongoing
//                                                           color: Colors.grey),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: SizeConfig.blockSizeHorizontal! * 1.2,
//                             ),
//                             height: SizeConfig.blockSizeVertical! * 25,
//                             width: SizeConfig.blockSizeHorizontal! * 35,
//                             // ignore: sort_child_properties_last
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 CustomText(
//                                   text: 'Student Performance Stats',
//                                   size: SizeConfig.blockSizeHorizontal! * 1.3,
//                                   weight: FontWeight.w600,
//                                   color: AppColors.blackcolors,
//                                 ),
//                                 CustomText(
//                                   text: 'Average Star Rating  : 3 out of 5',
//                                   size: SizeConfig.blockSizeHorizontal! * 1.3,
//                                   weight: FontWeight.w400,
//                                   color: AppColors.blackcolors,
//                                 ),
//                                 // ignore: prefer_const_constructors
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Icon(
//                                       Icons.star,
//                                       color: Colors.amber, // Golden color
//                                       size:
//                                           30.0, // Set the desired size of the star
//                                     ),
//                                     // ignore: prefer_const_constructors
//                                     Icon(
//                                       Icons.star,
//                                       color: Colors.amber,
//                                       size: 30.0,
//                                     ),
//                                     Icon(
//                                       Icons.star,
//                                       color: Colors.amber,
//                                       size: 30.0,
//                                     ),
//                                   ],
//                                 ),

//                                 CupertinoButton(
//                                   padding: EdgeInsets.all(0),
//                                   child: Container(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal:
//                                             SizeConfig.blockSizeHorizontal! * 5,
//                                         vertical:
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 0.5),
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                         color: AppColors.drivelink,
//                                         width: 2,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                     child: CustomText(
//                                       text: 'View All Feedbacks',
//                                       size:
//                                           SizeConfig.blockSizeHorizontal! * 1.3,
//                                       weight: FontWeight.w400,
//                                       color: AppColors.blackcolors,
//                                     ),
//                                   ),
//                                   onPressed: () {
//                                     Navigator.of(context).pushNamed(
//                                       Routes.adminStudentPerformenceFeedback,
//                                     );
//                                   },
//                                 )
//                               ],
//                             ),
//                             decoration: BoxDecoration(
//                               color: AppColors.whiteColor,
//                               borderRadius: BorderRadius.circular(20),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.2),
//                                   spreadRadius: 2,
//                                   blurRadius: 5,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ]),
//                   ],
//                 ),
//               ),
//             );
//           }));
//         },
//       ),
//     );
//   }

// // The custom progress indicator method

//   Widget buildProgressIndicator(String progress) {
//     List<String> parts = progress.split('/');
//     int completed = int.parse(parts[0]);
//     int total = int.parse(parts[1]);
//     double progressValue = completed / total;

//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         // Outer container to control the overall size
//         Container(
//           width: SizeConfig.blockSizeHorizontal! *
//               3, // Adjust the size of the progress indicator
//           height: SizeConfig.blockSizeHorizontal! * 3,
//           child: CircularProgressIndicator(
//             value: progressValue,
//             backgroundColor: Colors.grey.withOpacity(0.2),
//             valueColor:
//                 AlwaysStoppedAnimation<Color>(getProgressColor(progressValue)),
//             strokeWidth: 6.0,
//           ),
//         ),
//         // Padding around the text to provide more space
//         Padding(
//           padding: EdgeInsets.all(
//               16.0), // Adjust padding for more space inside the circle
//           child: CustomText(
//             text: '$completed/$total',
//             size: 12, // Adjust text size as per design
//           ),
//         ),
//       ],
//     );
//   }

// // Updated progress color logic

//   Color getProgressColor(double value) {
//     if (value < 0.25) {
//       return AppColors.buttonviolet; // Less than 25% - Blue
//     } else if (value < 0.75) {
//       return AppColors.darkyellowprogress; // Between 25% and 75% - Yellow
//     } else {
//       return AppColors.darkgreenprogress; // 75% and above - Green
//     }
//   }
// }






// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:northgateapp/Bloc/Admin%20Module%20Screens/Student%20Info%20Screen/bloc/admin_view_student_info_screen_bloc.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:northgateapp/widgets/custom_textfield.dart';
// import '../Admin Alert Dialog/admin_alert_dialog.dart';

// class AdminViewStudentInfoScreen extends StatefulWidget {
//   final String studentDocID;
//   const AdminViewStudentInfoScreen({super.key, required this.studentDocID});

//   @override
//   State<AdminViewStudentInfoScreen> createState() =>
//       _AdminViewStudentInfoScreenState();
// }

// class _AdminViewStudentInfoScreenState
//     extends State<AdminViewStudentInfoScreen> {
//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderSide: BorderSide(color: AppColors.drivelink, width: 2),
//     borderRadius: BorderRadius.circular(7),
//   );

//   late AdminViewStudentInfoScreenBloc bloc;

//   @override
//   void initState() {
//     bloc = AdminViewStudentInfoScreenBloc(studentDocId: widget.studentDocID)
//       ..add(AdminViewStudentInfoScreenInitialEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return BlocListener<AdminViewStudentInfoScreenBloc,
//         AdminViewStudentInfoScreenState>(
//       bloc: bloc,
//       listener: (context, state) {
//         // TODO: implement listener
//       },
//       child: BlocBuilder<AdminViewStudentInfoScreenBloc,
//           AdminViewStudentInfoScreenState>(
//         bloc: bloc,
//         builder: (context, state) {
//           return Scaffold(body: LayoutBuilder(builder: (context, constraints) {
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                     top: SizeConfig.blockSizeVertical! * 4,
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
//                           text: 'Student Info',
//                           weight: FontWeight.w700,
//                           size: SizeConfig.blockSizeHorizontal! * 2.2,
//                           color: AppColors.grey,
//                         ),
//                         Padding(
//                           padding: EdgeInsets.all(0),
//                           child: CupertinoButton(
//                               minSize: 1,
//                               color: AppColors.bluebuttoncolor,
//                               child: CustomText(
//                                 text: 'Update',
//                                 size: SizeConfig.blockSizeHorizontal! * 1,
//                                 weight: FontWeight.w700,
//                                 color: AppColors.whiteColor,
//                               ),
//                               onPressed: () {
//                                 showDialog(
//                                   context: context,
//                                   builder: (BuildContext context) {
//                                     return EditingEnrolledCourse();
//                                   },
//                                 );
//                               }),
//                         )
//                       ],
//                     )),
//                     SizedBox(
//                       height: SizeConfig.blockSizeHorizontal! * 1,
//                     ),
//                     Row(children: [
//                       Flexible(
//                         flex: 7,
//                         child: Container(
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
//                                 bottom: SizeConfig.blockSizeVertical! * 0),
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
//                                               controller: bloc.firstName,
//                                             )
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
//                                               keyboardType: TextInputType.text,
//                                               makeCaps: true,
//                                               forNotesField: true,
//                                               controller: bloc.lastName,
//                                             )
//                                           ],
//                                         ),
//                                       )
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
//                           Container(
//                             margin: EdgeInsets.all(16.0),
//                             padding: EdgeInsets.all(16.0),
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
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     CustomText(
//                                       text: 'Course Enrolment Summary',
//                                       size:
//                                           SizeConfig.blockSizeHorizontal! * 1.2,
//                                       weight: FontWeight.w700,
//                                     ),
//                                     CupertinoButton(
//                                       minSize: 1,
//                                       color: AppColors.bluebuttoncolor,
//                                       child: CustomText(
//                                         text: 'Add New Course',
//                                         size:
//                                             SizeConfig.blockSizeHorizontal! * 1,
//                                         weight: FontWeight.w700,
//                                         color: AppColors.whiteColor,
//                                       ),
//                                       onPressed: () {},
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(height: 16),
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
//                                     TableRow(
//                                       children: [
//                                         TableCell(
//                                           child: Padding(
//                                             padding: EdgeInsets.all(8.0),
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
//                                             padding: EdgeInsets.all(8.0),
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
//                                             padding: EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Progress',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                         TableCell(
//                                           child: Padding(
//                                             padding: EdgeInsets.all(8.0),
//                                             child: CustomText(
//                                               text: 'Status',
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               weight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     for (var course in bloc.courseDetails)
//                                       TableRow(
//                                         children: [
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: CustomText(
//                                                       text: course.courseName ??
//                                                           ''))),
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: CustomText(
//                                                       text:
//                                                           '${course.mentorNameFirstName} ${course.mentorNameLastName}'))),
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: buildProgressIndicator(
//                                                       '${course.completedSessions}/${course.sessions}'))),
//                                           TableCell(
//                                               child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.all(8.0),
//                                                   child: CustomText(
//                                                       text: course.active!
//                                                           ? 'Active'
//                                                           : 'Inactive'))),
//                                         ],
//                                       ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ]),
//                   ],
//                 ),
//               ),
//             );
//           }));
//         },
//       ),
//     );
//   }

// // The custom progress indicator method
//   Widget buildProgressIndicator(String progress) {
//     List<String> parts = progress.split('/');
//     int completed = int.parse(parts[0]);
//     int total = int.parse(parts[1]);
//     double progressValue = completed / total;

//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         CircularProgressIndicator(
//           value: progressValue,
//           backgroundColor: Colors.grey.withOpacity(0.2),
//           valueColor:
//               AlwaysStoppedAnimation<Color>(getProgressColor(progressValue)),
//           strokeWidth: 6.0,
//         ),
//         CustomText(
//           text: '$completed/$total',
//           size: 12, // Adjust text size as per design
//         ),
//       ],
//     );
//   }

// // The progress color based on the value
//   Color getProgressColor(double value) {
//     if (value <= 0.33) {
//       return Colors.red;
//     } else if (value <= 0.66) {
//       return Colors.orange;
//     } else {
//       return Colors.green;
//     }
//   }
// }







