// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Constants/asset_constants.dart';
// import 'package:northgateapp/Constants/string_constants.dart';
// import 'package:northgateapp/Helper/routes.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/screens/Admin%20Module%20Screens/Student%20Screens/admin_view_student_edit_screen.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import '../../../Bloc/Admin Module Screens/Admin All Students Listing Screen/bloc/admin_view_student_listing_screen_bloc.dart';
import '../../../Services/apiServices.dart';
import '../../Mentor Module Screens/mentor_dashboard_screen.dart';

// class AdminViewStudentListingScreen extends StatefulWidget {
//   @override
//   State<AdminViewStudentListingScreen> createState() =>
//       _AdminViewStudentListingScreenState();
// }

// class _AdminViewStudentListingScreenState
//     extends State<AdminViewStudentListingScreen> {
//   final DataGridController _controller = DataGridController();

//   late AdminViewStudentListingScreenBloc bloc;

//   bool aluminiStudents = true;

//   final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(10.0),
//     borderSide: BorderSide(color: Colors.grey),
//   );

//   final List<Student> students = [];
//   final TextEditingController searchController = TextEditingController();
//   final FocusNode searchFocusNode = FocusNode();
//   List<Student> filteredStudentsList = [];

//   @override
//   void initState() {
//     bloc = AdminViewStudentListingScreenBloc()
//       ..add(AdminViewStudentListingScreenInitialEvent());
//     super.initState();
//     filteredStudentsList = students;
//   }

//   void filterSearchResults(String query) {
//     List<Student> dummySearchList = [];
//     if (query.isNotEmpty) {
//       dummySearchList = students
//           .where((student) =>
//               student.name!.toLowerCase().contains(query.toLowerCase()) ||
//               student.phoneNumber!.contains(query) ||
//               student.graduationYear!.contains(query))
//           .toList();
//       setState(() {
//         filteredStudentsList = dummySearchList;
//       });
//     } else {
//       setState(() {
//         filteredStudentsList = students;
//       });
//     }
//     searchFocusNode.requestFocus(); // Keep the cursor in the search field
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);

//     double spacing = SizeConfig.blockSizeHorizontal! * 10;

//     // final StudentDataSource studentDataSource =
//     //     StudentDataSource(students, context: context);

//     return BlocListener<AdminViewStudentListingScreenBloc,
//         AdminViewStudentListingScreenState>(
//       bloc: bloc,
//       listener: (context, state) {
//         // TODO: implement listener
//       },
//       child: BlocBuilder<AdminViewStudentListingScreenBloc,
//           AdminViewStudentListingScreenState>(
//         bloc: bloc,
//         builder: (context, state) {
//           return Scaffold(
//             drawer: drawerWidget(
//               screen: StringConstants.mentorStudentsScreen,
//             ),
//             body: FutureBuilder(
//                 future: Apiservices().getStudents(),
//                 builder: (context, snapshot) {
//                   if (!snapshot.hasData ||
//                       snapshot.connectionState == ConnectionState.waiting) {
//                     return const CircularProgressIndicator();
//                   }
//                   if (students.isNotEmpty) {
//                     students.clear();
//                   }
//                   for (var i = 0; i < snapshot.data!.model!.length; i++) {
//                     var studentListingModel = snapshot.data!.model![i];

//                     students.add(
//                       Student(
//                           name:
//                               "${studentListingModel.firstName!} ${studentListingModel.lastName!}",
//                           phoneNumber:
//                               "+${studentListingModel.phoneCode!} ${studentListingModel.phoneNumber.toString()}",
//                           startDate:
//                               "22 JAN 2024", // Display formatted created timestamp
//                           graduationYear: "2024",
//                           context: context,
//                           docID: studentListingModel.id),
//                     );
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
//                                           CupertinoButton(
//                                             padding: EdgeInsets.all(0),
//                                             onPressed: () {
//                                               setState(() {
//                                                 aluminiStudents =
//                                                     true; // Set the state for Active Students
//                                               });
//                                             },
//                                             child: CustomText(
//                                               text: 'Active Students (120)',
//                                               weight: FontWeight.w600,
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               color: aluminiStudents
//                                                   ? AppColors
//                                                       .buttonviolet // Color when active
//                                                   : AppColors
//                                                       .textgrey, // Color when inactive
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                           ),
//                                           Container(
//                                             height: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 2,
//                                             width: 1,
//                                             color: AppColors.verticaldivider,
//                                           ),
//                                           SizedBox(
//                                             width: SizeConfig
//                                                     .blockSizeHorizontal! *
//                                                 1,
//                                           ),
//                                           CupertinoButton(
//                                             padding: EdgeInsets.all(0),
//                                             onPressed: () {
//                                               setState(() {
//                                                 aluminiStudents =
//                                                     false; // Set the state for Alumini
//                                               });
//                                             },
//                                             child: CustomText(
//                                               text: 'Alumini (2)',
//                                               weight: FontWeight.w600,
//                                               size: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   1.1,
//                                               color: aluminiStudents
//                                                   ? AppColors
//                                                       .textgrey // Color when inactive
//                                                   : AppColors
//                                                       .buttonviolet, // Color when active
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     SizedBox(
//                                         width: SizeConfig.blockSizeHorizontal! *
//                                             41),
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
//                                                 'Search by Name and Phone Number',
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
//                                           text: 'Add New Student',
//                                           size:
//                                               SizeConfig.blockSizeHorizontal! *
//                                                   1,
//                                           weight: FontWeight.w700,
//                                           color: AppColors.whiteColor,
//                                         ),
//                                         onPressed: () {
//                                           Navigator.of(context).pushNamed(
//                                             Routes.adminAddNewStudentScreen,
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
//                                   child: filteredStudentsList.isNotEmpty
//                                       ? SfDataGrid(
//                                           source: StudentDataSource(
//                                               filteredStudentsList, // Use filtered students list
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
//                                               columnName: 'name',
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
//                                               maximumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   30,
//                                               columnName: 'startDate',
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
//                                                   text: 'Start Date',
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
//                                               minimumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   15,
//                                               columnName: 'graduationYear',
//                                               // width: 160,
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
//                                                   text: 'Graduation Year',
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
//                                               minimumWidth: SizeConfig
//                                                       .blockSizeHorizontal! *
//                                                   15,
//                                               columnName: 'action',
//                                               label: Container(
//                                                 padding: EdgeInsets.all(8.0),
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
//                                                 child: CustomText(
//                                                   text: 'Action',
//                                                   size: 18,
//                                                   weight: FontWeight.w600,
//                                                   color:
//                                                       AppColors.headingintable,
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         )
//                                       : Center(
//                                           child: const Text(
//                                             'No students found with the following details:',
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

// class Student {
//   const Student(
//       {this.name,
//       this.phoneNumber,
//       //  this.course,
//       this.startDate,
//       // this.daysAgo,
//       // this.progress,
//       this.graduationYear,
//       required this.context,
//       required this.docID});

//   final String? name;
//   final String? phoneNumber;
//   // final String? course;
//   final String? startDate;
//   final String? docID;
//   // final String daysAgo;
//   // final String progress;
//   final String? graduationYear;
//   final BuildContext context;

//   String get fullName => '$name\n$phoneNumber';
//   String get fullStartDate => '$startDate';
//   // \n$daysAgo';
// }

// class StudentDataSource extends DataGridSource {
//   StudentDataSource(this.students, {required this.context}) {
//     buildDataGridRows(context);
//   }

//   void buildDataGridRows(BuildContext context) {
//     dataGridRows = students
//         .map<DataGridRow>((student) => DataGridRow(cells: [
//               DataGridCell<Widget>(
//                   columnName: 'name', value: buildNameColumn(student, context)),
//               // DataGridCell<Widget>(
//               //     columnName: 'course', value: buildMentorColumn(student)),
//               DataGridCell<Widget>(
//                   columnName: 'startDate',
//                   value: buildStartDateColumn(student)),
//               // DataGridCell<String>(
//               //     columnName: 'progress', value: student.progress),
//               DataGridCell<Widget>(
//                   columnName: 'graduationYear',
//                   value: buildGraduationYearColumn(student)),
//               // DataGridCell<Widget>(
//               //     columnName: 'Mentor', value: buildCourseColumn(student)),
//               DataGridCell<Widget>(
//                   columnName: 'action', value: buildActionColumn())
//             ]))
//         .toList();
//   }

//   List<Student> students = [];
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
//       // Container(
//       //     padding: EdgeInsets.all(8.0),
//       //     alignment: Alignment.center,
//       //     child: buildProgressIndicator(row.getCells()[3].value.toString())),
//       Container(
//           padding: const EdgeInsets.all(8.0),
//           alignment: Alignment.centerLeft,
//           child: row.getCells()[3].value),
//       // Container(
//       //     padding: const EdgeInsets.all(8.0),
//       //     alignment: Alignment.centerLeft,
//       //     child: row.getCells()[4].value),
//       // Container(
//       //     padding: EdgeInsets.all(8.0),
//       //     alignment: Alignment.centerLeft,
//       //     child: row.getCells()[5].value)
//     ]);
//   }

//   Widget buildNameColumn(Student student, BuildContext context) {
//     return CupertinoButton(
//       minSize: 2,
//       padding: const EdgeInsets.all(0),
//       onPressed: () {
//         print(student.docID.toString() +
//             "--------------------------------------------------------------");
//         Navigator.of(context).push(
//           MaterialPageRoute(
//             builder: (BuildContext context) =>
//                 AdminViewStudentEditScreen(studentDocID: student.docID!),
//           ),

//           // Routes.adminStudentInfoScreen,
//         );
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CustomText(text: student.name, size: 14, color: AppColors.name),
//           CustomText(
//               text: student.phoneNumber,
//               size: 12,
//               color: AppColors.buttonviolet),
//         ],
//       ),
//     );
//   }

//   // Widget buildMentorColumn(Student student) {
//   //   return CustomText(
//   //       text: student.course,
//   //       size: 14,
//   //       weight: FontWeight.w400,
//   //       color: AppColors.name);
//   // }

//   Widget buildStartDateColumn(Student student) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomText(text: student.startDate, size: 14, color: AppColors.name),
//         // CustomText(
//         //     text: student.daysAgo, size: 12, color: AppColors.buttonviolet),
//       ],
//     );
//   }

//   Widget buildGraduationYearColumn(Student student) {
//     return CustomText(
//         text: student.graduationYear, size: 14, color: AppColors.name);
//   }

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
//         CustomText(text: '$completed/$total', size: 12)
//       ],
//     );
//   }

//   // Widget buildCourseColumn(Student student) {
//   //   return CustomText(
//   //       text: student.course,
//   //       size: 14,
//   //       weight: FontWeight.w400,
//   //       color: AppColors.name);
//   // }

//   Widget buildActionColumn() {
//     return Row(
//       // mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         IconButton(
//           icon: Image.asset(AssetsConstants.driveiconsoriginalimage),
//           onPressed: () {
//             // Handle action
//           },
//         ),
//       ],
//     );
//   }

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
