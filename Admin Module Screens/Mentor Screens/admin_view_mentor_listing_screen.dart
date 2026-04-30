// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Constants/app_icons.dart';
// import 'package:northgateapp/Constants/asset_constants.dart';
// import 'package:northgateapp/Constants/string_constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/Mentor%20Models/mentor_listing_model.dart';
// import 'package:northgateapp/Services/Controllers/course_controller.dart';
// import 'package:northgateapp/Services/Controllers/mentor_controller.dart';
// import 'package:northgateapp/Services/apiServices.dart';
// import 'package:northgateapp/screens/Admin%20Module%20Screens/Mentor%20Screens/admin_view_mentor_edit_screen.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import '../../../Bloc/Admin Module Screens/Admin All Mentor Listing Screen/bloc/admin_view_mentor_listing_screen_bloc.dart';
import '../../Mentor Module Screens/mentor_dashboard_screen.dart';

// class AdminViewMentorListingScreen extends StatefulWidget {
//   @override
//   State<AdminViewMentorListingScreen> createState() =>
//       _AdminViewMentorListingScreenState();
// }

// class _AdminViewMentorListingScreenState
//     extends State<AdminViewMentorListingScreen> {
//   late Future<List<dynamic>> mentors;
//   final DataGridController _controller = DataGridController();
//   late AdminViewMentorListingScreenBloc bloc;
//   List<String> mentorCourses = [];
//   bool isLoading = true;
//   final List<Mentors> mentorSearch = [];

//   final TextEditingController searchController = TextEditingController();
//   final FocusNode searchFocusNode = FocusNode();
//   List<Mentors> filteredMentorsList = [];

//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(10.0),
//     borderSide: BorderSide(color: Colors.grey),
//   );

//   String getCourseListAsString({required List<String> coursesList}) {
//     String courses = "";
//     try {
//       for (var i = 0; i < coursesList.length; i++) {
//         if (i == 0) {
//           courses = coursesList[i];
//         } else {
//           courses = "$courses, ${coursesList[i]}";
//         }
//       }
//     } catch (e) {
//       throw Exception('Error: $e');
//     }
//     return courses;
//   }

//   final List<Mentors> mentorsLists = [];

//   @override
//   void initState() {
//     bloc = AdminViewMentorListingScreenBloc();
//     // ..add(AdminViewMentorListingScreenInitialEvent());
//     super.initState();
//     // mentors = fetchMentorsWithDio();
//     filteredMentorsList = mentorsLists;
//   }

//   void filterSearchResults(String query) {
//     List<Mentors> dummySearchList = [];
//     if (query.isNotEmpty) {
//       dummySearchList = mentorsLists
//           .where((mentorsList) =>
//               mentorsList.name!.toLowerCase().contains(query.toLowerCase()) ||
//               mentorsList.phoneNumber!.contains(query))
//           .toList();
//       setState(() {
//         filteredMentorsList = dummySearchList;
//       });
//     } else {
//       setState(() {
//         filteredMentorsList = mentorsLists;
//       });
//     }
//     searchFocusNode.requestFocus(); // Keep the cursor in the search field
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);

//     // double spacing = SizeConfig.blockSizeHorizontal! * 10;
//     // final StudentDataSource studentDataSource =
//     //     StudentDataSource(students, context: context);
//     return BlocListener<AdminViewMentorListingScreenBloc,
//         AdminViewMentorListingScreenState>(
//       bloc: bloc,
//       listener: (context, state) {
//         // TODO: implement listener
//       },
//       child: BlocBuilder<AdminViewMentorListingScreenBloc,
//           AdminViewMentorListingScreenState>(
//         bloc: bloc,
//         builder: (context, state) {
//           return Scaffold(
//             drawer: drawerWidget(
//               screen: StringConstants.mentorStudentsScreen,
//             ),
//             body: FutureBuilder(
//                 future: Apiservices().getMentor(),
//                 builder: (context, snapshot) {
//                   if (!snapshot.hasData ||
//                       snapshot.connectionState == ConnectionState.waiting) {
//                     return const CircularProgressIndicator();
//                   }
//                   if (mentorsLists.isNotEmpty) {
//                     mentorsLists.clear();
//                   }
//                   for (var i = 0; i < snapshot.data!.model!.length; i++) {
//                     var mentorListingModel = snapshot.data!.model![i];
//                     // mentorController.getCoursesDetailsOfAMentor(mentorDocId: widget.mentorDocId);
//                     // _courseController.getCourseDetails(docId: addNewMentorModel.)
//                     // mentorsList.add(Student("${addNewMentorModel.firstName!} ${addNewMentorModel.lastName!}", "+${addNewMentorModel.phoneCode!} ${addNewMentorModel.phoneNumber.toString()}", 'SAT - Maths', '12 April 2024','120 days ago', '3', '2025', '3', '3', '2.5',context: context));
//                     // String formattedCreatedTime = DateFormat('dd MMM yyyy').format(mentorListingModel.createdTimeStamp!.toDate());
//                     mentorsLists.add(Mentors(
//                         "${mentorListingModel.firstName!} ${mentorListingModel.lastName!}",
//                         "+${mentorListingModel.phoneCode!} ${mentorListingModel.phoneNumber.toString()}",
//                         getCourseListAsString(
//                             coursesList: mentorListingModel.coursesList!),
//                         "22 JAN 2024", // Display formatted created timestamp
//                         "${mentorListingModel.activeStudentsCount!}",
//                         "${mentorListingModel.aluminiStudentsCount!}",
//                         context: context,
//                         mentorDocId: mentorListingModel.id!));
//                   }
//                   return SingleChildScrollView(
//                     child: Row(
//                       children: [
//                         Flexible(
//                           flex: 19,
//                           child: Column(
//                             children: [
//                               LayoutBuilder(builder: (context, constraints) {
//                                 return Row(
//                                   // mainAxisAlignment:
//                                   //     MainAxisAlignment.spaceEvenly,
//                                   children: [
//                                     Container(
//                                       height:
//                                           SizeConfig.blockSizeHorizontal! * 3,
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1.3),
//                                       margin: EdgeInsets.symmetric(
//                                           horizontal:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   2,
//                                           vertical:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1),
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         color: AppColors.lightwhite,
//                                         border: Border.all(
//                                           color: AppColors.verticaldivider,
//                                         ),
//                                       ),
//                                       child: Row(
//                                         children: [
//                                           CustomText(
//                                             text: 'All  Mentors (120)',
//                                             weight: FontWeight.w600,
//                                             size: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1.1,
//                                             color: AppColors.buttonviolet,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     SizedBox(
//                                         width: SizeConfig.blockSizeHorizontal! *
//                                             49),
//                                     Container(
//                                       height:
//                                           SizeConfig.blockSizeHorizontal! * 3,
//                                       width:
//                                           SizeConfig.blockSizeHorizontal! * 18,
//                                       child: Center(
//                                         child: TextFormField(
//                                           controller: searchController,
//                                           focusNode: searchFocusNode,
//                                           decoration: InputDecoration(
//                                             labelText:
//                                                 'Search by Name, Phone Number, or Graduation Year',
//                                             border: reusableOutlineInputBorder,
//                                             enabledBorder:
//                                                 reusableOutlineInputBorder,
//                                             focusedBorder:
//                                                 reusableOutlineInputBorder,
//                                             errorBorder:
//                                                 reusableOutlineInputBorder,
//                                             focusedErrorBorder:
//                                                 reusableOutlineInputBorder,
//                                           ),
//                                           onChanged: (value) =>
//                                               filterSearchResults(value),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                         width: SizeConfig.blockSizeHorizontal! *
//                                             1.3),
//                                     CupertinoButton(
//                                         padding: EdgeInsets.all(
//                                             SizeConfig.blockSizeHorizontal! *
//                                                 1),
//                                         minSize: 1,
//                                         color: AppColors.bluebuttoncolor,
//                                         child: CustomText(
//                                           text: 'Add New Mentor',
//                                           size:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1,
//                                           weight: FontWeight.w700,
//                                           color: AppColors.whiteColor,
//                                         ),
//                                         onPressed: () {
//                                           Navigator.of(context).pushNamed(
//                                             Routes.adminAddNewMentorScreen,
//                                           );
//                                         }),
//                                   ],
//                                 );
//                               }),
//                               SizedBox(
//                                 height: SizeConfig.blockSizeVertical! * 2,
//                               ),
//                               Container(
//                                 height: SizeConfig.blockSizeVertical! * 78,
//                                 margin: EdgeInsets.symmetric(
//                                     horizontal:
//                                         SizeConfig.blockSizeHorizontal! * 2),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   color: AppColors.primary,
//                                 ),
//                                 child: Expanded(
//                                   child: filteredMentorsList.isNotEmpty
//                                       ? SfDataGrid(
//                                           source: MentorDataSource(
//                                               filteredMentorsList,
//                                               context: context),
//                                           isScrollbarAlwaysShown: true,
//                                           //  showVerticalScrollbar: true,
//                                           horizontalScrollPhysics:
//                                               const AlwaysScrollableScrollPhysics(),

//                                           showHorizontalScrollbar: true,
//                                           gridLinesVisibility:
//                                               GridLinesVisibility.both,
//                                           columnWidthMode:
//                                               ColumnWidthMode.fitByCellValue,
//                                           columnSizer: ColumnSizer(),
//                                           columnWidthCalculationRange:
//                                               ColumnWidthCalculationRange
//                                                   .allRows,
//                                           //columnWidthMode: ColumnWidthMode.auto,
//                                           columns: [
//                                             GridColumn(
//                                               // columnWidthMode: ColumnWidthMode.none,
//                                               maximumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   30,
//                                               // minimumWidth: spacing,
//                                               columnName: 'name & phone no',
//                                               // width: SizeConfig.blockSizeHorizontal!*25,
//                                               label: Container(
//                                                 decoration: BoxDecoration(
//                                                   border: Border(
//                                                     right: BorderSide(
//                                                       width: 1.0,
//                                                       color: Colors.grey
//                                                           .withOpacity(0.45),
//                                                     ),
//                                                     bottom: const BorderSide(
//                                                       width: 1.5,
//                                                       color: Colors.black,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 alignment: Alignment.centerLeft,
//                                                 child: const CustomText(
//                                                   text: 'Name & Ph No',
//                                                   size: 17,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),
//                                             GridColumn(
//                                               //       columnWidthMode: ColumnWidthMode.none,
//                                               maximumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   30,
//                                               minimumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   20,
//                                               columnName: 'course under..',
//                                               //  maximumWidth: spacing,
//                                               //minimumWidth: spacing,
//                                               // width: SizeConfig.blockSizeHorizontal!*10,
//                                               label: Container(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 decoration: BoxDecoration(
//                                                   border: Border(
//                                                     right: BorderSide(
//                                                       width: 1.0,
//                                                       color: Colors.grey
//                                                           .withOpacity(0.45),
//                                                     ),
//                                                     bottom: const BorderSide(
//                                                       width: 1.5,
//                                                       color: Colors.black,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 alignment: Alignment.centerLeft,
//                                                 child: const CustomText(
//                                                   text: 'Course under..',
//                                                   size: 18,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),
//                                             GridColumn(
//                                               maximumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   30,
//                                               // minimumWidth: spacing,
//                                               columnName: 'joined Date',
//                                               // width: 140,
//                                               label: Container(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 decoration: BoxDecoration(
//                                                   border: Border(
//                                                     right: BorderSide(
//                                                       width: 1.0,
//                                                       color: Colors.grey
//                                                           .withOpacity(0.45),
//                                                     ),
//                                                     bottom: const BorderSide(
//                                                       width: 1.5,
//                                                       color: Colors.black,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 alignment: Alignment.centerLeft,
//                                                 child: const CustomText(
//                                                   text: 'Joined Date',
//                                                   size: 18,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),
//                                             // GridColumn(
//                                             //   maximumWidth: SizeConfig
//                                             //           .blockSizeHorizontal! *
//                                             //       30,
//                                             //   minimumWidth: SizeConfig
//                                             //           .blockSizeHorizontal! *
//                                             //       15,
//                                             //   columnName: 'upcoming',
//                                             //   // width: 160,
//                                             //   label: Container(
//                                             //     padding:
//                                             //         const EdgeInsets.all(8.0),
//                                             //     decoration: BoxDecoration(
//                                             //       border: Border(
//                                             //         right: BorderSide(
//                                             //           width: 1.0,
//                                             //           color: Colors.grey
//                                             //               .withOpacity(0.45),
//                                             //         ),
//                                             //         bottom: const BorderSide(
//                                             //           width: 1.5,
//                                             //           color: Colors.black,
//                                             //         ),
//                                             //       ),
//                                             //     ),
//                                             //     alignment: Alignment.centerLeft,
//                                             //     child: const CustomText(
//                                             //       text: 'Upcoming',
//                                             //       size: 18,
//                                             //       weight: FontWeight.w600,
//                                             //       color:
//                                             //           AppColors.headingintable,
//                                             //     ),
//                                             //   ),
//                                             // ),
//                                             GridColumn(
//                                               maximumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   30,
//                                               minimumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   10,
//                                               columnName: 'active Students',
//                                               // width: 120,
//                                               label: Container(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 decoration: BoxDecoration(
//                                                   border: Border(
//                                                     right: BorderSide(
//                                                       width: 1.0,
//                                                       color: Colors.grey
//                                                           .withOpacity(0.45),
//                                                     ),
//                                                     bottom: const BorderSide(
//                                                       width: 1.5,
//                                                       color: Colors.black,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 alignment: Alignment.centerLeft,
//                                                 child: const CustomText(
//                                                   text: 'Active Students',
//                                                   size: 18,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),

//                                             GridColumn(
//                                               columnName: 'alumini',
//                                               label: Container(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 decoration: BoxDecoration(
//                                                   border: Border(
//                                                     right: BorderSide(
//                                                       width: 1.0,
//                                                       color: Colors.grey
//                                                           .withOpacity(0.45),
//                                                     ),
//                                                     bottom: const BorderSide(
//                                                       width: 1.5,
//                                                       color: Colors.black,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 alignment: Alignment.centerLeft,
//                                                 child: const CustomText(
//                                                   text: 'Alumini Students',
//                                                   size: 18,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),
//                                             // GridColumn(
//                                             //   columnName: 'avg Rating',
//                                             //   label: Container(
//                                             //     padding:
//                                             //         const EdgeInsets.all(8.0),
//                                             //     decoration: BoxDecoration(
//                                             //       border: Border(
//                                             //         right: BorderSide(
//                                             //           width: 1.0,
//                                             //           color: Colors.grey
//                                             //               .withOpacity(0.45),
//                                             //         ),
//                                             //         bottom: const BorderSide(
//                                             //           width: 1.5,
//                                             //           color: Colors.black,
//                                             //         ),
//                                             //       ),
//                                             //     ),
//                                             //     alignment: Alignment.centerLeft,
//                                             //     child: const CustomText(
//                                             //       text: 'Avg Rating',
//                                             //       size: 18,
//                                             //       weight: FontWeight.w600,
//                                             //       color:
//                                             //           AppColors.headingintable,
//                                             //     ),
//                                             //   ),
//                                             // ),
//                                           ],
//                                         )
//                                       : const Center(
//                                           child: Text(
//                                             'No mentors found with the following details:',
//                                             style: TextStyle(
//                                               fontSize: 18,
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.red,
//                                             ),
//                                             textAlign: TextAlign.center,
//                                           ),
//                                         ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//           );
//         },
//       ),
//     );
//   }
// }

// class Mentors {
//   Mentors(
//     this.name,
//     this.phoneNumber,
//     this.course,
//     this.startDate,

//     //  this.upcoming,
//     this.activeStudents,
//     //this.availableSlots,
//     this.alumini,
//     // this.avgRating,
//     {
//     required this.context,
//     required this.mentorDocId,
//   });

//   final String? name;
//   final String? phoneNumber;
//   final String? course;
//   final String? startDate;

//   // final String? upcoming;
//   final String? activeStudents;
//   final BuildContext context;
//   // final String? availableSlots;
//   final String? alumini;
//   final String mentorDocId;
//   //final String? avgRating;
//   String get fullName => '$name\n$phoneNumber';
//   String get fullStartDate => '$startDate';
// }

// class MentorDataSource extends DataGridSource {
//   MentorDataSource(this.mentorsLists, {required this.context}) {
//     buildDataGridRows(context);
//   }

//   void buildDataGridRows(BuildContext context) {
//     dataGridRows = mentorsLists
//         .map<DataGridRow>((mentorsList) => DataGridRow(cells: [
//               DataGridCell<Widget>(
//                   columnName: 'name & phone no',
//                   value: buildNameColumn(mentorsList, context)),
//               DataGridCell<Widget>(
//                   columnName: 'course under..',
//                   value: buildCourseColumn(mentorsList)),
//               DataGridCell<Widget>(
//                   columnName: 'joined Date',
//                   value: buildStartDateColumn(mentorsList)),
//               // DataGridCell<Widget>(
//               //     columnName: 'upcoming',
//               //     value: buildUpcomingColumn(mentorsList)),
//               DataGridCell<Widget>(
//                   columnName: 'upcoming',
//                   value: buildActiveStudentsColumn(mentorsList)),
//               DataGridCell<Widget>(
//                   columnName: 'alumini',
//                   value: buildAluminiColumn(mentorsList)),
//               // DataGridCell<Widget>(
//               //     columnName: 'available slots',
//               //     value: buildAvailableSlotsColumn(mentorsList)),
//               // DataGridCell<Widget>(
//               //     columnName: 'avg Rating',
//               //     value: buildAvgRatingColumn(mentorsList))
//             ]))
//         .toList();
//   }

//   List<Mentors> mentorsLists = [];
//   List<DataGridRow> dataGridRows = [];

//   BuildContext context;
//   @override
//   List<DataGridRow> get rows => dataGridRows;

//   @override
//   DataGridRowAdapter buildRow(DataGridRow row) {
//     return DataGridRowAdapter(cells: [
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[0].value),
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[1].value),
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[2].value),
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[3].value),
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[4].value),
//       // Container(
//       //     padding: const EdgeInsets.all(8.0),
//       //     alignment: Alignment.centerLeft,
//       //     child: row.getCells()[5].value),
//       // Container(
//       //     padding: const EdgeInsets.all(8.0),
//       //     alignment: Alignment.centerLeft,
//       //     child: row.getCells()[6].value),
//       // Container(
//       //     padding: const EdgeInsets.all(8.0),
//       //     alignment: Alignment.centerLeft,
//       //     child: row.getCells()[7].value)
//     ]);
//   }

//   Widget buildNameColumn(Mentors mentor, BuildContext context) {
//     return CupertinoButton(
//       minSize: 2,
//       padding: const EdgeInsets.all(0),
//       onPressed: () {
//         Navigator.of(context).push(MaterialPageRoute(
//             builder: (context) => AdminViewMentorEditScreen(
//                   mentorDocId: mentor.mentorDocId,
//                 )));
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CustomText(text: mentor.name, size: 14, color: AppColors.name),
//           CustomText(
//               text: mentor.phoneNumber,
//               size: 12,
//               color: AppColors.buttonviolet),
//         ],
//       ),
//     );
//   }
// }

// Widget buildCourseColumn(Mentors student) {
//   return CustomText(
//       text: student.course,
//       size: 14,
//       weight: FontWeight.w400,
//       color: AppColors.name);
// }

// Widget buildStartDateColumn(Mentors student) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       CustomText(text: student.startDate, size: 14, color: AppColors.name),
//       // CustomText(
//       //     text: student.daysAgo, size: 12, color: AppColors.buttonviolet),
//     ],
//   );
// }

// Widget buildActiveStudentsColumn(Mentors student) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       CustomText(text: student.activeStudents, size: 14, color: AppColors.name),
//     ],
//   );
// }

// // Widget buildUpcomingColumn(Mentors student) {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     children: [
// //       CustomText(text: student.upcoming, size: 14, color: AppColors.name),
// //     ],
// //   );
// // }

// Widget buildAluminiColumn(Mentors student) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       CustomText(text: student.alumini, size: 14, color: AppColors.name),
//     ],
//   );
// }

// Widget buildAvailableSlotsColumn(Mentors student) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       CustomText(text: student.availableSlots, size: 14, color: AppColors.name),
//     ],
//   );
// }

// Widget buildAvgRatingColumn(Mentors student) {
//   return Row(
//     // mainAxisAlignment: MainAxisAlignment.spaceAround,
//     // crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       CustomText(text: student.avgRating, size: 14, color: AppColors.name),
//       SizedBox(
//         width: SizeConfig.blockSizeHorizontal! * 2,
//       ),
//       IconButton(
//         icon: SvgPicture.asset(AppIcons.averageRating),
//         onPressed: () {
//           // Handle action
//         },
//       ),
//     ],
//   );
// }
