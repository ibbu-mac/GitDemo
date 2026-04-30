
// ignore_for_file: prefer_const_constructors, non_constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constants/app_colors.dart';
import '../../../Helper/size_config.dart';
import '../../../widgets/custom_text.dart';
// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Helper/size_config.dart';


// import 'package:northgateapp/widgets/custom_text.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';






// class AdminViewMentorPaymentDashboardScreen extends StatefulWidget {
//   @override
//   State<AdminViewMentorPaymentDashboardScreen> createState() => _AdminViewMentorPaymentDashboardScreenState();
// }

// class _AdminViewMentorPaymentDashboardScreenState extends State<AdminViewMentorPaymentDashboardScreen> {

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     final List<Student> students = [
//       Student('Karan Sharma', '+91 9876543210', 'SAT - Maths', '12 April 2024', '120 days ago', 'Scheduled'),
//       Student('Rohan Mehta', '+91 9876543211', 'SAT - English', '13 April 2024', '119 days ago',  'Feedback Pending'),
//       Student('Neha Gupta', '+91 9876543212', 'SAT - Science', '14 April 2024', '118 days ago',  'Hold Late Feedback'),
//       Student('Amit Singh', '+91 9876543213', 'SAT - Maths', '15 April 2024', '117 days ago', 'Paid'),
//       Student('Karan Sharma', '+91 9876543210', 'SAT - Maths', '12 April 2024', '120 days ago',  'Scheduled'),
//       Student('Rohan Mehta', '+91 9876543211', 'SAT - English', '13 April 2024', '119 days ago',  'Scheduled'),
//       Student('Neha Gupta', '+91 9876543212', 'SAT - Science', '14 April 2024', '118 days ago',  'Scheduled'),
//       Student('Amit Singh', '+91 9876543213', 'SAT - Maths', '15 April 2024', '117 days ago',  'Scheduled'),
//       Student('Karan Sharma', '+91 9876543210', 'SAT - Maths', '12 April 2024', '120 days ago',  'Scheduled'),
//       Student('Rohan Mehta', '+91 9876543211', 'SAT - English', '13 April 2024', '119 days ago',  'Scheduled'),
//       Student('Neha Gupta', '+91 9876543212', 'SAT - Science', '14 April 2024', '118 days ago',  'Scheduled'),
//       Student('Amit Singh', '+91 9876543213', 'SAT - Maths', '15 April 2024', '117 days ago',  'Scheduled'),
//       Student('Karan Sharma', '+91 9876543210', 'SAT - Maths', '12 April 2024', '120 days ago', 'Paid'),
//       Student('Rohan Mehta', '+91 9876543211', 'SAT - English', '13 April 2024', '119 days ago',  'Paid'),
//       Student('Neha Gupta', '+91 9876543212', 'SAT - Science', '14 April 2024', '118 days ago',  'Paid'),
//       Student('Amit Singh', '+91 9876543213', 'SAT - Maths', '15 April 2024', '117 days ago',  'Paid'),
//       // Add more student data here
//     ];

//     final StudentDataSource studentDataSource = StudentDataSource(students);

//     return Scaffold(
//       body: Row(
//         children: [
         
//           Flexible(
//             flex: 19,
//             child: Container(
//               height: SizeConfig.blockSizeVertical!*100,
//               //color: Colors.green,
//               margin: EdgeInsets.symmetric(vertical: SizeConfig.blockSizeHorizontal!*1.3,horizontal: SizeConfig.blockSizeHorizontal!*1),
//               child: Column(
//                 children: [
//                   Align(
//                     alignment: Alignment.topLeft,
//                     child: Padding(
//                       padding:  EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*2),
//                       child: CustomText(
//                                      text: 'Mentors Payment Dashboard : Dinesh Kumar',
//                                      weight: FontWeight.w700,
//                                      size: SizeConfig.blockSizeHorizontal! * 2.2,
//                                      color: AppColors.grey,
//                                      //textAlign: TextAlign.left,
//                                    ),
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       upperCirclesText('1000','Credits Per Sessions'),
//                       upperCirclesText('26','Total Sessions'),
//                       upperCirclesText('22','Completed Sessions'),
//                       upperCirclesText('22000','Credits Earned this month'),
                     
                    
//                     ],
//                        ), 
//                    Row(
//                     children: [
//                       Container(
//                         height: SizeConfig.blockSizeHorizontal! * 3.5,
//                        // width: SizeConfig.blockSizeHorizontal!*25,
//                         padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal! * 0.7),
//                         margin: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*2,vertical: SizeConfig.blockSizeHorizontal!*1),
//                         decoration: BoxDecoration(
//                           //borderRadius: BorderRadius.circular(10),
//                           color: AppColors.lightwhite,
//                           border: Border.all(
//                             color: AppColors.verticaldivider,
//                           ),
//                         ),
//                         child: Center(
//                           child: Row(
//                             children: [
//                               CupertinoButton(
//                                 padding: EdgeInsets.all(0),
//                                 minSize: 2,
//                                 onPressed: () {},
//                            child:    CustomText(
//                                   text: 'Sessions History (4)',
//                                   weight: FontWeight.w600,
//                                   size: SizeConfig.blockSizeHorizontal! * 1.1,
//                                   color: AppColors.buttonviolet,
//                                 ), 
                               
//                               ),
//                               SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                               Container(
//                                 height: SizeConfig.blockSizeHorizontal! * 9,
//                                 width: 1,
//                                 color: AppColors.verticaldivider,
//                               ),
//                               SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                              CupertinoButton(
//                                padding: EdgeInsets.all(0),
//                                 minSize: 2,
//                               child: CustomText(
//                                 text: 'Credit Reports',
//                                 weight: FontWeight.w400,
//                                 size: SizeConfig.blockSizeHorizontal! * 1,
//                                 color: AppColors.textgrey,
//                               ),
//                               onPressed: (){
//                               //   Navigator.push(
//                               //   context,
//                               //   MaterialPageRoute(builder: (context) => 
//                               //   PaymentDashboardScreen()
//                               //   ),
//                               // );
//                               })
//                             ],
//                           ),
//                         ),
//                       ),
                    
//                     ],
//                        ), 
//                        SizedBox(height: SizeConfig.blockSizeVertical!*1,),
//                   Container(
//                    // height: SizeConfig.blockSizeHorizontal!*48,
//                     margin: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*2),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                          color: AppColors.primary,
//                     ),
                 
//                     child: SfDataGrid(
//                       source: studentDataSource,
//                         isScrollbarAlwaysShown: true,
//                       //  showVerticalScrollbar: true,
//                       // showHorizontalScrollbar: true,
//                       gridLinesVisibility: GridLinesVisibility.both,
//                       columnWidthMode: ColumnWidthMode.fill,
//                       columns: [
                        
//                         GridColumn(
//                           columnName: 'student',
//                           label: Container(
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 right: BorderSide(
//                                   width: 1.0,
//                                   color: Colors.grey.withOpacity(0.45),
//                                 ),
//                                 bottom: const BorderSide(
//                                   width: 1.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                             padding: EdgeInsets.all(8.0),
//                             alignment: Alignment.centerLeft,
//                             child: CustomText(
//                               text: 'Student',
//                               size: SizeConfig.blockSizeHorizontal!*1.1,
//                               weight: FontWeight.w600,
//                               color: AppColors.headingintable,
//                               ),
//                           ),
//                         ),
//                         GridColumn(
//                           columnName: 'course',
//                           label: Container(
//                             padding: EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 right: BorderSide(
//                                   width: 1.0,
//                                   color: Colors.grey.withOpacity(0.45),
//                                 ),
//                                 bottom: const BorderSide(
//                                   width: 1.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                             alignment: Alignment.centerLeft,
//                             child: CustomText(
//                               text: 'Course',
//                              size: SizeConfig.blockSizeHorizontal!*1.1,
//                               weight: FontWeight.w600,
//                               color: AppColors.headingintable,
//                             ),
//                           ),
//                         ),
//                         GridColumn(
//                           columnName: 'session & Date',
//                           label: Container(
//                             padding: EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 right: BorderSide(
//                                   width: 1.0,
//                                   color: Colors.grey.withOpacity(0.45),
//                                 ),
//                                 bottom: const BorderSide(
//                                   width: 1.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                             alignment: Alignment.centerLeft,
//                             child: CustomText(
//                               text: 'Session & Date',
//                                size: SizeConfig.blockSizeHorizontal!*1.1,
//                               weight: FontWeight.w600,
//                               color: AppColors.headingintable,
//                               ),
//                           ),
//                         ),
                       
//                         GridColumn(
//                           columnName: 'status',
//                           label: Container(
//                             padding: EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 right: BorderSide(
//                                   width: 1.0,
//                                   color: Colors.grey.withOpacity(0.45),
//                                 ),
//                                 bottom: const BorderSide(
//                                   width: 1.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                             alignment: Alignment.centerLeft,
//                             child: CustomText(
//                               text: 'Status',
//                            size: SizeConfig.blockSizeHorizontal!*1.1,
//                               weight: FontWeight.w600,
//                               color: AppColors.headingintable,
//                             ),
//                           ),
//                         ),
//                         GridColumn(
//                           columnName: 'Action',
//                           label: Container(
//                             padding: EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 right: BorderSide(
//                                   width: 1.0,
//                                   color: Colors.grey.withOpacity(0.45),
//                                 ),
//                                 bottom: const BorderSide(
//                                   width: 1.5,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                             alignment: Alignment.centerLeft,
//                             child: CustomText(
//                               text: 'Action',
//                                size: SizeConfig.blockSizeHorizontal!*1.1,
//                               weight: FontWeight.w600,
//                               color: AppColors.headingintable,
//                               ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 //  Expanded(child: PaginationWidget())
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Container upperCirclesText() {
//   //   return Container(
//   //                     height: SizeConfig.blockSizeHorizontal! *8,
//   //                     width: SizeConfig.blockSizeHorizontal!*17,
//   //                     padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal! * 1.3,vertical: SizeConfig.blockSizeHorizontal!*1.3),
//   //                      margin: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*2,vertical: SizeConfig.blockSizeHorizontal!*1),
//   //                     decoration: BoxDecoration(
//   //                       borderRadius: BorderRadius.circular(10),
//   //                       color: AppColors.lightwhite,
//   //                       border: Border.all(
//   //                         color: AppColors.buttonviolet,
//   //                         width: 3
//   //                       ),
//   //                     ),
//   //                     child: Column(
//   //                       children: [
//   //                         CustomText(
//   //                              text: '1000 INR',
//   //                              weight: FontWeight.w600,
//   //                              size: SizeConfig.blockSizeHorizontal! * 2.2,
//   //                              color: AppColors.buttonviolet,
//   //                              textAlign: TextAlign.center,
//   //                            ),
//   //                           //  SizedBox(height: SizeConfig.blockSizeHorizontal!*1.7,),
//   //                           Spacer(),
//   //                        CustomText(
//   //                           text: 'Credits Earned this month',
//   //                           weight: FontWeight.w400,
//   //                           size: SizeConfig.blockSizeHorizontal! * 1,
//   //                           color: AppColors.textgrey,
//   //                         ),
//   //                       ],
//   //                     ),
//   //                   );
//   // }
//   Container upperCirclesText(String amount,String Text) {
//   return Container(
//     height: SizeConfig.blockSizeHorizontal! * 8,
//     width: SizeConfig.blockSizeHorizontal! * 17,
//     padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal! * 1.3, ),
//     margin: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal! * 2, vertical: SizeConfig.blockSizeHorizontal! * 1),
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(10),
//       color: AppColors.lightwhite,
//       border: Border.all(
//         color: AppColors.buttonviolet,
//         width: 3,
//       ),
//     ),
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Spacer(),
//         CustomText(
//           text: '$amount INR',
//           weight: FontWeight.w600,
//           size: SizeConfig.blockSizeHorizontal! * 2.2,
//           color: AppColors.buttonviolet,
//           textAlign: TextAlign.center,
//         ),
//         Spacer(),
//         CustomText(
//           text: '$Text',
//           weight: FontWeight.w400,
//           size: SizeConfig.blockSizeHorizontal! * 1,
//           color: AppColors.textgrey,
//         ),
//         Spacer(),
//       ],
//     ),
//   );
// }

// }

//  class Student {
//   Student(this.name, this.phoneNumber, this.course, this.startDate, this.daysAgo, this.graduationYear);

//   final String name;
//   final String phoneNumber;
//   final String course;
//   final String startDate;
//   final String daysAgo;

//   final String graduationYear;

//   String get fullName => '$name\n$phoneNumber';
//   String get fullStartDate => '$startDate\n$daysAgo';
// }
// class StudentDataSource extends DataGridSource {
//   StudentDataSource(this.students) {
//     buildDataGridRows();
//   }

//   void buildDataGridRows() {
//     dataGridRows = students
//         .map<DataGridRow>((student) => DataGridRow(cells: [
//               DataGridCell<Widget>(columnName: 'student', value: buildStudentColumn(student)),
//               DataGridCell<Widget>(columnName: 'course', value: buildCourseColumn(student)),
//               DataGridCell<Widget>(columnName: 'session &Date', value: buildSessionDateColumn(student)),
//               DataGridCell<Widget>(columnName: 'status', value:  buildStatusColumn(student)),
//               DataGridCell<Widget>(columnName: 'action', value: buildActionColumn())
//             ]))
//         .toList();
//   }

//   List<Student> students = [];
//   List<DataGridRow> dataGridRows = [];

//   @override
//   List<DataGridRow> get rows => dataGridRows;

//   @override
//   DataGridRowAdapter buildRow(DataGridRow row) {
//     return DataGridRowAdapter(cells: [
//       Container(padding: EdgeInsets.all(8.0), alignment: Alignment.centerLeft, child: row.getCells()[0].value),
//       Container(padding: EdgeInsets.all(8.0), alignment: Alignment.centerLeft, child: row.getCells()[1].value),
//       Container(padding: EdgeInsets.all(8.0), alignment: Alignment.centerLeft, child: row.getCells()[2].value),
//       Container(padding: EdgeInsets.all(8.0), alignment: Alignment.centerLeft, child: row.getCells()[3].value),
//       Container(padding: EdgeInsets.all(8.0), alignment: Alignment.centerLeft, child: row.getCells()[4].value)
//     ]);
//   }

//   Widget buildStudentColumn(Student student) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomText(text: student.name, size: SizeConfig.blockSizeHorizontal!*1, color: AppColors.name),
//         CustomText(text: student.phoneNumber, size: SizeConfig.blockSizeHorizontal!*0.9, color: AppColors.buttonviolet),
//       ],
//     );
//   }

//   Widget buildCourseColumn(Student student) {
//     return CustomText(
//       text: student.course,
//       size: SizeConfig.blockSizeHorizontal!*1.1,
//       weight: FontWeight.w400,
//       color: AppColors.name
//     );
//   }

//   Widget buildSessionDateColumn(Student student) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomText(text: student.startDate, size: SizeConfig.blockSizeHorizontal!*1, color: AppColors.name),
//         CustomText(text: student.daysAgo, size: SizeConfig.blockSizeHorizontal!*0.9, color: AppColors.buttonviolet),
//       ],
//     );
//   }

//   Widget buildStatusColumn(Student student) {
//     return CustomText(
//       text: student.graduationYear,
//       size: SizeConfig.blockSizeHorizontal!*1,
//       color: AppColors.name,
//       weight: FontWeight.w400,
//     );
//   }


//   Widget buildActionColumn() {
//     return Row(
//       children: [
//        IconButton(
//         onPressed: () {}, 
//         icon: Icon(
//           Icons.message,
//           color: AppColors.iconsred,
//              size: 20,
//           ),
        
//        )
       
//       ],
//     );
//   }



// }






// class PaginationWidget extends StatefulWidget {
//   @override
//   _PaginationWidgetState createState() => _PaginationWidgetState();
// }

// class _PaginationWidgetState extends State<PaginationWidget> {
//   int currentPage = 1;
//   int totalPages = 4; 

//   Widget getPageContent(int page) {
   
//     switch (page) {
//       case 1:
//         return AdminViewMentorPaymentDashboardScreen();
//       case 2:
//        // return dummycreditsscreen();
//       // case 3:
//       //   return Center(child: Text('Content of Page 3'));
//       // case 4:
//       //   return Center(child: Text('Content of Page 4'));
//       default:
//         return Center(child: Text('Page not found'));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Expanded(child: getPageContent(currentPage)),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Go to'),
//             SizedBox(width: 8),
//             SizedBox(
//               width: 50,
//               child: TextField(
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(),
//                 ),
//                 keyboardType: TextInputType.number,
//                 onSubmitted: (value) {
//                   int page = int.tryParse(value) ?? currentPage;
//                   if (page > 0 && page <= totalPages) {
//                     setState(() {
//                       currentPage = page;
//                     });
//                   }
//                 },
//               ),
//             ),
//             SizedBox(width: 8),
//             Text('page'),
//             SizedBox(width: SizeConfig.blockSizeHorizontal!*30),
//             IconButton(
//               icon: Icon(Icons.arrow_back),
//               onPressed: currentPage > 1
//                   ? () {
//                       setState(() {
//                         currentPage--;
//                       });
//                     }
//                   : null,
//             ),
//             for (int i = 1; i <= totalPages; i++)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                 child: InkWell(
//                   onTap: () {
//                     setState(() {
//                       currentPage = i;
//                     });
//                   },
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     alignment: Alignment.center,
//                     decoration: BoxDecoration(
//                       color: currentPage == i ? Colors.blue : Colors.white,
//                       border: Border.all(color: Colors.black),
//                       borderRadius: BorderRadius.circular(4.0),
//                     ),
//                     child: Text(
//                       i.toString(),
//                       style: TextStyle(
//                         color: currentPage == i ? Colors.white : Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             IconButton(
//               icon: Icon(Icons.arrow_forward),
//               onPressed: currentPage < totalPages
//                   ? () {
//                       setState(() {
//                         currentPage++;
//                       });
//                     }
//                   : null,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
