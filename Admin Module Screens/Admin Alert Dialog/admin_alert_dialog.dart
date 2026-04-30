// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace, unused_local_variable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:validators/validators.dart';
// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Constants/asset_constants.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/course_model.dart';
// import 'package:northgateapp/Models/mentor_model.dart';
// import 'package:northgateapp/widgets/custom_text.dart';
import '../../../Bloc/Admin Module Screens/Add New Course  Screen For Student/bloc/add_new_course_for_student_dialog_bloc.dart';
import '../../../Bloc/Admin Module Screens/Add New Course Popup/bloc/add_new_mentor_training_dialog_bloc.dart';
import '../../../Bloc/Admin Module Screens/Add New Course Popup/bloc/add_new_mentor_training_dialog_state.dart';
import '../../../Bloc/Admin Module Screens/Student Info Screen/bloc/admin_view_student_info_screen_bloc.dart';
import '../../../Bloc/Admin Module Screens/Student Info Screen/bloc/admin_view_student_info_screen_state.dart';
import '../../../Constants/app_colors.dart';
import '../../../Constants/utilities.dart';
import '../../../Helper/size_config.dart';
import '../../../Models/course_model.dart';
import '../../../Models/mentor_model.dart';
import '../../../Services/apiServices.dart';
import '../../../widgets/custom_text.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class AddNewCourseForStudentDialog extends StatefulWidget {
//   final CourseModel? courseModel;
//   final String? documentId;

//   AddNewCourseForStudentDialog({this.courseModel, this.documentId});
//   @override
//   State<AddNewCourseForStudentDialog> createState() =>
//       _AddNewCourseForStudentDialogState();
// }

// class _AddNewCourseForStudentDialogState
//     extends State<AddNewCourseForStudentDialog> {
//   late AddNewCourseForStudentDialogBloc bloc;

//   @override
//   void initState() {
//     super.initState();
//     bloc = AddNewCourseForStudentDialogBloc();
//     if (widget.courseModel != null) {
//       bloc.courseTitleController.text = widget.courseModel!.title ?? '';
//       bloc.courseDriveLinkController.text = widget.courseModel!.driveLink ?? '';
//       bloc.courseDescriptionController.text =
//           widget.courseModel!.description ?? '';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//       borderSide: BorderSide(
//        // color: AppColors.drivelink, 
//         width: 2),
//       borderRadius: BorderRadius.circular(7),
//     );

//     return BlocListener<AddNewCourseForStudentDialogBloc,
//         AddNewCourseForStudentDialogState>(
//       bloc: bloc,
//       listener: (context, state) {
//         if (state is AddNewCourseForStudentDialogServiceCallSuccessState) {
//           EasyLoading.showSuccess(widget.documentId == null
//               ? 'Course added successfull!'
//               : 'Course updated successfull!');
//           Navigator.pop(context);
//         } else if (state is AddNewCourseForStudentDialogServiceCallErrorState) {
//           EasyLoading.showError('Error: Please enter the course correctly');
//         }
//       },
//       child: BlocBuilder<AddNewCourseForStudentDialogBloc,
//           AddNewCourseForStudentDialogState>(
//         bloc: bloc,
//         builder: (context, state) {
//           if (state is AddNewCourseForStudentDialogLoadingState) {
//             return Center(child: CircularProgressIndicator());
//           }
//           return AlertDialog(
//             backgroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             content: Container(
//               width: 600,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           widget.documentId == null
//                               ? 'Add New Course'
//                               : 'Edit Course',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.blue,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                       CupertinoButton(
//                         child: Icon(Icons.close, color: Colors.black),
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Title',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                   //color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseTitleController,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(width: 20),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Drive Link',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                  // color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextFormField(
//                               controller: bloc.courseDriveLinkController,
//                               keyboardType: TextInputType.url,
//                               decoration: InputDecoration(
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: BorderSide(color: Colors.grey),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: BorderSide(color: Colors.blue),
//                                 ),
//                                 hintText: 'Enter course drive link',
//                               ),
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) {
//                                   return 'Please enter a link';
//                                 } else if (!Uri.parse(value).isAbsolute ||
//                                     !Uri.parse(value)
//                                         .scheme
//                                         .startsWith('http')) {
//                                   return 'Please enter a valid URL';
//                                 }
//                                 return null;
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Thumbnail',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                 //  color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseThumbnailController,
//                               maxLines: 5,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                                 suffixIcon: Center(
//                                   // child: CupertinoButton(
//                                   //   onPressed: () {},
//                                   //   child: Image.asset(
//                                   //     AssetsConstants.addbutton,
//                                   //     width: 24.0,
//                                   //     height: 24.0,
//                                   //   ),
//                                   // ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(width: 20),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Description',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                   //color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseDescriptionController,
//                               maxLines: 5,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Align(
//                     alignment: Alignment.center,
//                     child: CupertinoButton(
//                       onPressed: () {
//                         if (bloc.courseTitleController.text.trim().isEmpty ||
//                             bloc.courseDriveLinkController.text
//                                 .trim()
//                                 .isEmpty ||
//                             bloc.courseThumbnailController.text
//                                 .trim()
//                                 .isEmpty ||
//                             bloc.courseDescriptionController.text
//                                 .trim()
//                                 .isEmpty) {
//                           showToast("Please fill all required fields");
//                           return;
//                         }
//                         bloc.add(AddNewCourseForStudentDialogServiceCallEvent(
//                             documentId: widget.documentId));
//                       },
//                       child: CustomText(
//                         text: widget.documentId == null ? 'Done' : 'Update',
//                         // size: SizeConfig.blockSizeHorizontal! * 1.5,
//                         // color: AppColors.buttonviolet,
//                         weight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class AddNewMentorTrainingDialog extends StatefulWidget {
//   final MentorTrainingModel? mentorTrainingModel;
//   final String? documentId; // Added for editing

//   AddNewMentorTrainingDialog({this.mentorTrainingModel, this.documentId});
//   @override
//   State<AddNewMentorTrainingDialog> createState() =>
//       _AddNewMentorTrainingDialogState();
// }

// class _AddNewMentorTrainingDialogState
//     extends State<AddNewMentorTrainingDialog> {
//   late AddNewMentorTrainingDialogBloc bloc;

//   @override
//   void initState() {
//     super.initState();
//     bloc = AddNewMentorTrainingDialogBloc();
//     if (widget.mentorTrainingModel != null) {
//       bloc.courseTitleController.text = widget.mentorTrainingModel!.title ?? '';
//       bloc.courseDriveLinkController.text =
//           widget.mentorTrainingModel!.driveLink ?? '';
//       bloc.courseDescriptionController.text =
//           widget.mentorTrainingModel!.description ?? '';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//       borderSide: BorderSide(
//       //  color: AppColors.drivelink, 
//         width: 2),
//       borderRadius: BorderRadius.circular(7),
//     );

//     return BlocListener<AddNewMentorTrainingDialogBloc,
//         AddNewMentorTrainingDialogState>(
//       bloc: bloc,
//       listener: (context, state) {
//         if (state is AddNewMentorTrainingDialogServiceCallSuccessState) {
//           EasyLoading.showSuccess(widget.documentId == null
//               ? 'Course added successfully!'
//               : 'Course Updated successfully!');
//           Navigator.pop(context);
//         } else if (state is AddNewMentorTrainingDialogServiceCallErrorState) {
//           EasyLoading.showError('Error: Please enter the course correctly');
//         }
//       },
//       child: BlocBuilder<AddNewMentorTrainingDialogBloc,
//           AddNewMentorTrainingDialogState>(
//         bloc: bloc,
//         builder: (context, state) {
//           if (state is AddNewMentorTrainingDialogLoading) {
//             return Center(child: CircularProgressIndicator());
//           }
//           return AlertDialog(
//             backgroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             content: Container(
//               width: 600,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           widget.documentId == null
//                               ? 'Add New Mentor Training Course'
//                               : 'Edit Mentor Training Course',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.blue,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                       CupertinoButton(
//                         child: Icon(Icons.close, color: Colors.black),
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Title',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                 //  color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseTitleController,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(width: 20),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Drive Link',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                  // color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseDriveLinkController,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 CustomText(
//                                   text: 'Course Description',
//                                   weight: FontWeight.w400,
//                                   size: 14,
//                                   color: Colors.black,
//                                 ),
//                                 CustomText(
//                                   text: "*",
//                                   size: 20,
//                                   weight: FontWeight.w500,
//                                  // color: AppColors.redColor,
//                                 ),
//                               ],
//                             ),
//                             TextField(
//                               controller: bloc.courseDescriptionController,
//                               maxLines: 5,
//                               decoration: InputDecoration(
//                                 border: reusableOutlineInputBorder,
//                                 enabledBorder: reusableOutlineInputBorder,
//                                 focusedBorder: reusableOutlineInputBorder,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Align(
//                     alignment: Alignment.center,
//                     child: CupertinoButton(
//                       onPressed: () {
//                         if (bloc.courseTitleController.text.trim().isEmpty ||
//                             bloc.courseDriveLinkController.text
//                                 .trim()
//                                 .isEmpty ||
//                             bloc.courseThumbnailController.text
//                                 .trim()
//                                 .isEmpty ||
//                             bloc.courseDescriptionController.text
//                                 .trim()
//                                 .isEmpty) {
//                           showToast("Please fill all required fields");
//                           return;
//                         }
//                         bloc.add(AddNewMentorTrainingDialogServiceCallEvent(
//                             documentId: widget.documentId));
//                       },
//                       child: CustomText(
//                         text: widget.documentId == null ? 'Done' : 'Update',
//                         // size: SizeConfig.blockSizeHorizontal! * 1.5,
//                         // color: AppColors.buttonviolet,
//                         weight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

//Editing a Enrolled Course
class EditingEnrolledCourse extends StatefulWidget {
  final String studentDocID;

  const EditingEnrolledCourse({super.key, required this.studentDocID});

  @override
  _EditingEnrolledCourseState createState() => _EditingEnrolledCourseState();
}

class _EditingEnrolledCourseState extends State<EditingEnrolledCourse> {
  String meetingLink = 'https://meet.google.com/aos-nrwk-zmp';
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  late AdminViewStudentInfoScreenBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = AdminViewStudentInfoScreenBloc(studentDocId: widget.studentDocID)
      ..add(AdminViewStudentInfoScreenInitialServiceEvent());
  }

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(
       // color: AppColors.drivelink, 
        width: 2),
      borderRadius: BorderRadius.circular(7),
    );
    return AlertDialog(
     // backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Container(
        width: SizeConfig.blockSizeHorizontal! * 40,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomText(
                      text: 'Editing an Enrolled Course',
                      size: SizeConfig.blockSizeHorizontal! * 2.2,
                      weight: FontWeight.w700,
                      textAlign: TextAlign.center,
                      //color: AppColors.buttonviolet,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
              // Loop through each course in bloc.courseDetails
              ...bloc.courseDetails.map((course) => Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CustomText(
                                text: 'Course Name: ',
                                size: SizeConfig.blockSizeHorizontal! * 1.2,
                                weight: FontWeight.w400,
                              ),
                              CustomText(
                                text: course.courseName ?? '',
                                size: SizeConfig.blockSizeHorizontal! * 1.2,
                                weight: FontWeight.w400,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: 'Progress',
                                size: SizeConfig.blockSizeHorizontal! * 1.2,
                                weight: FontWeight.w400,
                              ),
                              SizedBox(width: 8),
                              Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: buildProgressIndicator(
                                      '${course.completedSessions ?? 0}/${course.sessions}'))
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: 'Mentor: ',
                            weight: FontWeight.w400,
                            size: SizeConfig.blockSizeHorizontal! * 1.3,
                            color: Colors.black,
                          ),
                          SizedBox(
                              width: SizeConfig.blockSizeHorizontal! * 0.3),
                          CustomText(
                            text:
                                '${course.mentorNameFirstName} ${course.mentorNameLastName}',
                            size: SizeConfig.blockSizeHorizontal! * 1.3,
                            weight: FontWeight.w400,
                          ),
                          SizedBox(
                              width: SizeConfig.blockSizeHorizontal! * 0.7),
                          CupertinoButton(
                           // color: AppColors.buttonviolet,
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    SizeConfig.blockSizeHorizontal! * 0.8,
                                vertical: SizeConfig.blockSizeVertical! * 0.8),
                            onPressed: () {
                              Navigator.pop(context);
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return MentorChangingAlertDialog();
                                },
                              );
                            },
                            child: CustomText(
                              text: 'Change Mentor',
                              size: SizeConfig.blockSizeHorizontal! * 0.9,
                              weight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      // Divider(
                      //   color: AppColors.lineDividerTrainingModules
                      //   ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: 'Sessions',
                            weight: FontWeight.w400,
                            size: SizeConfig.blockSizeHorizontal! * 1.2,
                           // color: AppColors.blackcolors,
                          ),
                          SizedBox(width: SizeConfig.blockSizeHorizontal! * 2),
                          SizedBox(
                            width: SizeConfig.blockSizeHorizontal! * 14,
                            child: TextFormField(
                              initialValue: '22',
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  border: reusableOutlineInputBorder,
                                  enabledBorder: reusableOutlineInputBorder,
                                  focusedBorder: reusableOutlineInputBorder),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.5),
                    ],
                  )),
              SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.5),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CupertinoButton(
                    //color: AppColors.pinkbackgroundend,
                    borderRadius: BorderRadius.circular(8.0),
                    padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.blockSizeHorizontal! * 2),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: CustomText(
                      text: 'End',
                      size: SizeConfig.blockSizeHorizontal! * 1,
                      weight: FontWeight.w700,
                     // color: AppColors.pinkendtext,
                    ),
                  ),
                  CupertinoButton(
                   // color: AppColors.buttonviolet,
                    borderRadius: BorderRadius.circular(8.0),
                    padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.blockSizeHorizontal! * 2),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: CustomText(
                      text: 'Update',
                      size: SizeConfig.blockSizeHorizontal! * 1,
                      weight: FontWeight.w700,
                      //color: AppColors.whiteColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProgressIndicator(String progress) {
    List<String> parts = progress.split('/');
    int completed = int.parse(parts[0]);
    int total = int.parse(parts[1]);
    double progressValue = completed / total;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer container to control the overall size
        Container(
          width: SizeConfig.blockSizeHorizontal! *
              3, // Adjust the size of the progress indicator
          height: SizeConfig.blockSizeHorizontal! * 3,
          // child: CircularProgressIndicator(
          //   value: progressValue,
          //   backgroundColor: Colors.grey.withOpacity(0.2),
          //   valueColor:
          //       AlwaysStoppedAnimation<Color>(getProgressColor(progressValue)),
          //   strokeWidth: 6.0,
          // ),
        ),
        // Padding around the text to provide more space
        Padding(
          padding: EdgeInsets.all(
              16.0), // Adjust padding for more space inside the circle
          child: CustomText(
            text: '$completed/$total',
            size: 12, // Adjust text size as per design
          ),
        ),
      ],
    );
  }

// Updated progress color logic

  // Color getProgressColor(double value) {
  //   if (value < 0.25) {
  //     return AppColors.buttonviolet; // Less than 25% - Blue
  //   } else if (value < 0.75) {
  //     return AppColors.darkyellowprogress; // Between 25% and 75% - Yellow
  //   } else {
  //     return AppColors.darkgreenprogress; // 75% and above - Green
  //   }
  // }
}

//Mentor Changing Alertdialog
class MentorChangingAlertDialog extends StatefulWidget {
  @override
  State<MentorChangingAlertDialog> createState() =>
      _MentorChangingAlertDialogState();
}

class _MentorChangingAlertDialogState extends State<MentorChangingAlertDialog> {
  // Track the checked state for each module item.
  final Map<String, bool> _checkedModules = {
    'Rahul Kumar': false,
    'Karthik Kumar': false,
    'Bikdei Kumar': false,
    'Peieuw Kumar': false,
  };
  final List<MentorsNames> mentorsLists = [];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Apiservices().getMentor(),
        builder: (context, snapshot) {
          if (!snapshot.hasData ||
              snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }
          for (var i = 0; i < snapshot.data!.model!.length; i++) {
            var mentorListingModel = snapshot.data!.model![i];
            mentorsLists.add(MentorsNames(
                "${mentorListingModel.firstName!} ${mentorListingModel.lastName!}",
                context: context,
                mentorDocId: mentorListingModel.id!));
          }
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            content: Container(
              width: SizeConfig.screenWidth! < 600
                  ? 300
                  : SizeConfig.blockSizeHorizontal! * 30,
              height: SizeConfig.screenWidth! < 600
                  ? 230
                  : SizeConfig.blockSizeHorizontal! * 23,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Change Mentor',
                            size: SizeConfig.screenWidth! < 600
                                ? 21
                                : SizeConfig.blockSizeHorizontal! * 2.1,
                            weight: FontWeight.w600,
                            //color: AppColors.blackcolors,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.close),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: SizeConfig.screenWidth! < 600
                          ? 20
                          : SizeConfig.blockSizeHorizontal! * 2.0,
                    ),
                    Column(
                      children: _checkedModules.keys.map((title) {
                        return Column(
                          children: [
                            _buildModuleItem(title),
                            Divider(
                                color: AppColors.lineDividerTrainingModules),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget _buildModuleItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            text: title,
            size: SizeConfig.screenWidth! < 600
                ? 18
                : SizeConfig.blockSizeHorizontal! * 1.8,
            color: AppColors.buttonviolet,
            weight: FontWeight.w400,
          ),
          IconButton(
            icon: Icon(
              _checkedModules[title]!
                  ? Icons.check_circle
                  : Icons.circle_outlined,
              color: _checkedModules[title]! ? Colors.green : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _checkedModules[title] = !_checkedModules[title]!;
              });
            },
          ),
        ],
      ),
    );
  }
}

class MentorsNames {
  MentorsNames(
    this.name, {
    required this.context,
    required this.mentorDocId,
  });

  final String? name;
  final BuildContext context;
  final String mentorDocId;
  //final String? avgRating;
}
// class EditingEnrolledCourse extends StatefulWidget {
//   final String studentDocID;
//   const EditingEnrolledCourse({super.key, required this.studentDocID});
//   @override
//   _EditingEnrolledCourseState createState() => _EditingEnrolledCourseState();
// }

// class _EditingEnrolledCourseState extends State<EditingEnrolledCourse> {
//   String? selectedStudent;
//   String? selectedMentor;
//   String meetingLink = 'https://meet.google.com/aos-nrwk-zmp';
//   DateTime selectedDate = DateTime.now();
//   TimeOfDay selectedTime = TimeOfDay.now();
//   late TextEditingController dateController;
//   late AdminViewStudentInfoScreenBloc bloc;
//   void initState() {
//     bloc = AdminViewStudentInfoScreenBloc(studentDocId: widget.studentDocID)
//       ..add(AdminViewStudentInfoScreenInitialServiceEvent());
//     super.initState();
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   // Future<void> _selectDate(BuildContext context) async {
//   //   final DateTime? picked = await showDatePicker(
//   //     context: context,
//   //     initialDate: selectedDate,
//   //     firstDate: DateTime(2022),
//   //     confirmText: "Done",
//   //     // barrierColor: Colors.green,
//   //     // barrierLabel: "Done",
//   //     lastDate: DateTime(2101),
//   //   );
//   //   if (picked != null && picked != selectedDate) {
//   //     setState(() {
//   //       selectedDate = picked;
//   //       dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
//   //       // "${selectedDate.toLocal()}".split(' ')[0];
//   //     });
//   //   }
//   // }

//   // Future<void> _selectTime(BuildContext context) async {
//   //   final TimeOfDay? picked = await showTimePicker(
//   //     context: context,
//   //     initialTime: selectedTime,
//   //   );
//   //   if (picked != null && picked != selectedTime) {
//   //     setState(() {
//   //       selectedTime = picked;
//   //     });
//   //   }
//   // }

//   @override
//   Widget build(BuildContext context) {
//     final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
//       borderSide: BorderSide(color: AppColors.drivelink, width: 2),
//       borderRadius: BorderRadius.circular(7),
//     );
//     final timeController =
//         TextEditingController(text: selectedTime.format(context));

//     return AlertDialog(
//       // elevation: 80,
//       // shadowColor: AppColors.greenColor,
//       backgroundColor: AppColors.primary,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       content: Container(
//         width: SizeConfig.blockSizeHorizontal! * 40,
//         //height: SizeConfig.blockSizeHorizontal!*24,
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 // mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Expanded(
//                       child: CustomText(
//                     text: 'Editing a Enrolled Course',
//                     size: SizeConfig.blockSizeHorizontal! * 2.2,
//                     weight: FontWeight.w700,
//                     textAlign: TextAlign.center,
//                     color: AppColors.buttonviolet,
//                   )),
//                   IconButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       icon: Icon(Icons.close))
//                 ],
//               ),
//               SizedBox(
//                 height: SizeConfig.blockSizeHorizontal! * 2,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // for (var course in bloc.courseDetails)
//                   Row(
//                     children: [
//                       CustomText(
//                         text: 'Course Name : ',
//                         size: SizeConfig.blockSizeHorizontal! * 1.2,
//                         weight: FontWeight.w400,
//                       ),
//                       CustomText(
//                         text: 'Sat Math',
//                         //text: course.courseName ?? '',
//                         size: SizeConfig.blockSizeHorizontal! * 1.2,
//                         weight: FontWeight.w400,
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       CustomText(
//                         text: 'Progress',
//                         size: SizeConfig.blockSizeHorizontal! * 1.2,
//                         weight: FontWeight.w400,
//                       ),
//                       CircularProgressIndicator(
//                         value: 6 / 17,
//                         backgroundColor: Colors.grey.shade300,
//                         valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               SizedBox(
//                 height: SizeConfig.blockSizeHorizontal! * 1.4,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CustomText(
//                     text: 'Mentor : ',
//                     weight: FontWeight.w400,
//                     size: SizeConfig.blockSizeHorizontal! * 1.3,
//                     color: Colors.black,
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 0.3),
//                   CustomText(
//                     text: 'Barani Kumar',
//                     size: SizeConfig.blockSizeHorizontal! * 1.3,
//                     weight: FontWeight.w400,
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 0.7),
//                   CupertinoButton(
//                     color: AppColors.buttonviolet,
//                     padding: EdgeInsets.symmetric(
//                         horizontal: SizeConfig.blockSizeHorizontal! * 0.8,
//                         vertical: SizeConfig.blockSizeVertical! * 0.8),
//                     onPressed: () {
//                       Navigator.pop(context);
//                       showDialog(
//                         context: context,
//                         builder: (BuildContext context) {
//                           return MentorChangingAlertDialog(); // Show the dialog for editing
//                         },
//                       );
//                     },
//                     child: CustomText(
//                       text: 'Change Mentor',
//                       size: SizeConfig.blockSizeHorizontal! * 0.9,
//                       weight: FontWeight.w400,
//                       color: Colors.white,
//                     ),
//                   ),

//                   // SizedBox(
//                   //   width: SizeConfig.blockSizeHorizontal! * 15,
//                   //   child: DropdownButtonFormField<String>(
//                   //     dropdownColor: Colors.white,
//                   //     decoration: InputDecoration(
//                   //         hintText: 'Select Mentor',
//                   //         border: reusableOutlineInputBorder,
//                   //         enabledBorder: reusableOutlineInputBorder,
//                   //         focusedBorder: reusableOutlineInputBorder),
//                   //     items: [
//                   //       DropdownMenuItem(
//                   //           value: 'Dinesh Kumar', child: Text('Dinesh Kumar')),
//                   //       DropdownMenuItem(
//                   //           value: 'Mentor 2', child: Text('Mentor 2')),
//                   //       DropdownMenuItem(
//                   //           value: 'Mentor 3', child: Text('Mentor 3')),
//                   //     ],
//                   //     onChanged: (value) {
//                   //       setState(() {
//                   //         selectedMentor = value;
//                   //       });
//                   //     },
//                   //     value: selectedMentor,
//                   //   ),
//                   // ),
//                 ],
//               ),
//               SizedBox(
//                 height: SizeConfig.blockSizeHorizontal! * 1.4,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CustomText(
//                     text: 'Sessions',
//                     weight: FontWeight.w400,
//                     size: SizeConfig.blockSizeHorizontal! * 1.2,
//                     color: AppColors.blackcolors,
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 2),
//                   SizedBox(
//                     width: SizeConfig.blockSizeHorizontal! * 14,
//                     child: TextFormField(
//                       initialValue: '22',
//                       keyboardType: TextInputType.number,
//                       decoration: InputDecoration(
//                           border: reusableOutlineInputBorder,
//                           enabledBorder: reusableOutlineInputBorder,
//                           focusedBorder: reusableOutlineInputBorder),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.5),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   CupertinoButton(
//                       color: AppColors.pinkbackgroundend,
//                       borderRadius: BorderRadius.circular(8.0),
//                       padding: EdgeInsets.symmetric(
//                           horizontal: SizeConfig.blockSizeHorizontal! * 2),
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       child: CustomText(
//                         text: 'End',
//                         size: SizeConfig.blockSizeHorizontal! * 1,
//                         weight: FontWeight.w700,
//                         color: AppColors.pinkendtext,
//                       )),
//                   //Raj Said to Remove
//                   //  CupertinoButton(
//                   //   color: AppColors.yellowbackgroundpause,
//                   //   borderRadius: BorderRadius.circular(8.0),
//                   //   padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*2),
//                   //   onPressed: () {
//                   //     Navigator.pop(context);
//                   //   },
//                   //   child: CustomText(text: 'Pause',size: SizeConfig.blockSizeHorizontal!*1,weight: FontWeight.w700,color: AppColors.yellowpausetext,)
//                   // ),
//                   CupertinoButton(
//                       color: AppColors.buttonviolet,
//                       borderRadius: BorderRadius.circular(8.0),
//                       padding: EdgeInsets.symmetric(
//                           horizontal: SizeConfig.blockSizeHorizontal! * 2),
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       child: CustomText(
//                         text: 'Update',
//                         size: SizeConfig.blockSizeHorizontal! * 1,
//                         weight: FontWeight.w700,
//                         color: AppColors.whiteColor,
//                       )),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
