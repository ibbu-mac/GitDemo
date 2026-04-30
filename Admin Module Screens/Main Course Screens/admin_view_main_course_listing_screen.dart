// ignore_for_file: unnecessary_import, prefer_const_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:northgateapp/Constants/app_colors.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/Models/course_model.dart';
// import 'package:northgateapp/Models/mentor_model.dart';
// import 'package:northgateapp/Services/Controllers/course_controller.dart';

// import 'package:northgateapp/widgets/custom_text.dart';

import '../../../Bloc/Admin Module Screens/Main Course Listing Screen/bloc/admin_view_main_course_listing_screen_bloc.dart';
import '../../../Constants/app_colors.dart';
import '../../../Constants/app_defaults.dart';
import '../../../Helper/size_config.dart';
import '../../../Services/Controllers/course_controller.dart';
import '../../../widgets/custom_text.dart';
import '../Admin Alert Dialog/admin_alert_dialog.dart';

//adminViewMainCourseListingScreen and mentorTrainingModulesListingScreen

// class AdminViewMainCourseListingScreen extends StatefulWidget {
//   @override
//   State<AdminViewMainCourseListingScreen> createState() =>
//       _AdminViewMainCourseListingScreenState();
// }

// class _AdminViewMainCourseListingScreenState
//     extends State<AdminViewMainCourseListingScreen> {
//   bool _showMentorTrainingModules = true;

//   late AdminViewMainCourseListingScreenBloc bloc;

//   @override
//   void initState() {
//     bloc = AdminViewMainCourseListingScreenBloc()
//       ..add(AdminViewMainCourseListingScreenInitialEvent());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(
//       body: BlocListener<AdminViewMainCourseListingScreenBloc,
//           AdminViewMainCourseListingScreenState>(
//         bloc: bloc,
//         listener: (context, state) {},
//         child: BlocBuilder<AdminViewMainCourseListingScreenBloc,
//             AdminViewMainCourseListingScreenState>(
//           bloc: bloc,
//           builder: (context, state) {
//             return Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         height: SizeConfig.blockSizeHorizontal! * 3,
//                         padding: EdgeInsets.symmetric(
//                             horizontal: SizeConfig.blockSizeHorizontal! * 1.3),
//                         margin: EdgeInsets.symmetric(
//                             horizontal: SizeConfig.blockSizeHorizontal! * 2),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(10),
//                           color: AppColors.lightwhite,
//                           border: Border.all(
//                             color: AppColors.verticaldivider,
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             CupertinoButton(
//                               padding: EdgeInsets.all(0),
//                               onPressed: () {
//                                 setState(() {
//                                   _showMentorTrainingModules = true;
//                                 });
//                               },
//                               child: CustomText(
//                                 text: 'Main Courses',
//                                 weight: FontWeight.w600,
//                                 size: SizeConfig.blockSizeHorizontal! * 1.1,
//                                 color: _showMentorTrainingModules
//                                     ? AppColors.buttonviolet
//                                     : AppColors.textgrey,
//                               ),
//                             ),
//                             SizedBox(
//                                 width: SizeConfig.blockSizeHorizontal! * 1),
//                             Container(
//                               height: SizeConfig.blockSizeHorizontal! * 9,
//                               width: 1,
//                               color: AppColors.verticaldivider,
//                             ),
//                             SizedBox(
//                                 width: SizeConfig.blockSizeHorizontal! * 1),
//                             CupertinoButton(
//                               padding: EdgeInsets.all(0),
//                               onPressed: () {
//                                 setState(() {
//                                   _showMentorTrainingModules = false;
//                                 });
//                               },
//                               child: CustomText(
//                                 text: 'Mentor Training Modules',
//                                 weight: FontWeight.w600,
//                                 size: SizeConfig.blockSizeHorizontal! * 1,
//                                 color: _showMentorTrainingModules
//                                     ? AppColors.textgrey
//                                     : AppColors.buttonviolet,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       CupertinoButton(
//                           color: AppColors.buttonviolet,
//                           padding: EdgeInsets.symmetric(
//                               horizontal:
//                                   SizeConfig.blockSizeHorizontal! * 1.3),
//                           child: CustomText(
//                             text: _showMentorTrainingModules == true
//                                 ? 'Add New Course'
//                                 : 'Add New Mentor Training',
//                             size: SizeConfig.blockSizeHorizontal! * 1,
//                             weight: FontWeight.w700,
//                             color: AppColors.whiteColor,
//                           ),
//                           onPressed: () {
//                             if (_showMentorTrainingModules) {
//                               showDialog(
//                                 context: context,
//                                 builder: (context) =>
//                                     AddNewCourseForStudentDialog(),
//                               );
//                             } else {
//                               showDialog(
//                                 context: context,
//                                 builder: (context) =>
//                                     AddNewMentorTrainingDialog(),
//                               );
//                             }
//                           })
//                     ],
//                   ),
//                   SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.6),
//                   Expanded(
//                     child: LayoutBuilder(
//                       builder: (context, constraints) {
//                         int crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
//                         return _showMentorTrainingModules == true
//                             ? mainCourseGridWidget(crossAxisCount)
//                             : mentorTrainingGridWidget(crossAxisCount);
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget mentorTrainingGridWidget(int crossAxisCount) {
//     return StreamBuilder<QuerySnapshot<Object?>>(
//       stream: bloc.mentorTrainingStream,
//       builder: (context, snapshot) {
//         if (!snapshot.hasData ||
//             snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }
//         return GridView.builder(
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: crossAxisCount,
//             crossAxisSpacing: 8.0,
//             mainAxisSpacing: 8.0,
//           ),
//           itemCount: snapshot.data!.docs.length,
//           itemBuilder: (context, index) {
//             MentorTrainingModel mentorTrainingModel =
//                 MentorTrainingModel.fromJson(
//                     snapshot.data!.docs[index].data() as Map<String, dynamic>);
//             return GestureDetector(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => AddNewMentorTrainingDialog(
//                     mentorTrainingModel: mentorTrainingModel,
//                     documentId: snapshot.data!.docs[index].id,
//                   ),
//                 );
//               },
//               child: MentorTrainingModulesCard(
//                 title: mentorTrainingModel.title!,
//                 link: mentorTrainingModel.driveLink!,
//                 mentorcourseImage: AssetsConstants.mentortraingimages,
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget mainCourseGridWidget(int crossAxisCount) {
//     return StreamBuilder<QuerySnapshot<Object?>>(
//       stream: bloc.courseStream,
//       builder: (context, snapshot) {
//         if (!snapshot.hasData ||
//             snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }
//         return GridView.builder(
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: crossAxisCount,
//             crossAxisSpacing: 8.0,
//             mainAxisSpacing: 8.0,
//           ),
//           itemCount: snapshot.data!.docs.length,
//           itemBuilder: (context, index) {
//             CourseModel courseModel = CourseModel.fromJson(
//                 snapshot.data!.docs[index].data() as Map<String, dynamic>);
//             return GestureDetector(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => AddNewCourseForStudentDialog(
//                     courseModel: courseModel,
//                     documentId: snapshot.data!.docs[index].id,
//                   ),
//                 );
//               },
//               child: MainCourseCard(
//                 demandRanking: '${index + 1}st',
//                 title: courseModel.title!,
//                 link: courseModel.driveLink!,
//                 mentorcourseImage: AssetsConstants.satenglishadmin,
//                 courseDocId: snapshot.data!.docs[index].id,
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

class MainCourseCard extends StatelessWidget {
  final String title;
  final String link;
  final String mentorcourseImage;
  final String demandRanking;
  final String courseDocId;

  MainCourseCard({
    required this.title,
    required this.link,
    required this.demandRanking,
    required this.mentorcourseImage,
    required this.courseDocId,
    // required this.activeStudents,
    //  required this.activeMentors,
    //  required this.alumni,
  });

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder reusableOutlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.demandborder, width: 1),
      borderRadius: BorderRadius.circular(7),
    );

    return Scaffold(
      body: Container(
        height: SizeConfig.blockSizeVertical! * 45,
        width: SizeConfig.blockSizeHorizontal! * 22,
        decoration: BoxDecoration(
          border: Border.all(
              color: AppColors.coursecardborder.withOpacity(0.10), width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  mentorcourseImage,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.8),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.blockSizeHorizontal! * 1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    color: AppColors.buttonviolet,
                    weight: FontWeight.w800,
                    size: SizeConfig.blockSizeHorizontal! * 1.1,
                  ),
                  SizedBox(height: 8),
                  FutureBuilder(
                      future: CourseController()
                          .getActiveStudentsCountOfACourse(
                              courseDocId: courseDocId),
                      builder: (context, snapshot) {
                        return CustomText(
                          text:
                              'No of Active Students:  ${snapshot.data != null || snapshot.connectionState == ConnectionState.waiting ? snapshot.data : 0}',
                          size: SizeConfig.blockSizeHorizontal! * 1.1,
                          weight: FontWeight.w400,
                          color: AppColors.blackcolors,
                        );
                      }),
                  FutureBuilder(
                      future: CourseController()
                          .getMentorCountOfACourse(courseDocId: courseDocId),
                      builder: (context, snapshot) {
                        return CustomText(
                          text:
                              'No of Active Mentors: ${snapshot.data != null || snapshot.connectionState == ConnectionState.waiting ? snapshot.data : 0}',
                          size: SizeConfig.blockSizeHorizontal! * 1.1,
                          weight: FontWeight.w400,
                          color: AppColors.blackcolors,
                        );
                      }),
                  FutureBuilder(
                      future: CourseController()
                          .getPassedOutStudentsCountOfACourse(
                              courseDocId: courseDocId),
                      builder: (context, snapshot) {
                        return CustomText(
                          text:
                              'No of Alumni\'s: ${snapshot.data != null || snapshot.connectionState == ConnectionState.waiting ? snapshot.data : 0}',
                          size: SizeConfig.blockSizeHorizontal! * 1.1,
                          weight: FontWeight.w400,
                          color: AppColors.blackcolors,
                        );
                      }),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.8),
            Center(
              child: Container(
                margin: EdgeInsets.only(
                    bottom: SizeConfig.blockSizeHorizontal! * 1),
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 2,
                  vertical: SizeConfig.blockSizeVertical! * 1,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.demandborder,
                    width: 1,
                  ),
                ),
                child: CustomText(
                  text: 'Demand Ranking: $demandRanking',
                  size: SizeConfig.blockSizeHorizontal! * 1.1,
                  weight: FontWeight.w600,
                  color: AppColors.blackcolors,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MentorTrainingModulesCard extends StatelessWidget {
  final String title;
  final String link;
  final String drivetext;
  final String mentorcourseImage;

  MentorTrainingModulesCard({
    required this.title,
    required this.link,
    this.drivetext = 'Drive Link',
    required this.mentorcourseImage,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Container(
        height: SizeConfig.blockSizeVertical! * 40,
        width: SizeConfig.blockSizeHorizontal! * 22,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppDefaults.boxShadows,
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  mentorcourseImage,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.blockSizeHorizontal! * 1,
                    vertical: SizeConfig.blockSizeVertical! * 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //   const Spacer(),
                    CustomText(
                      text: title,
                      weight: FontWeight.w800,
                      color: AppColors.buttonviolet,
                      size: SizeConfig.blockSizeHorizontal! * 1.3,
                    ),
                    SizedBox(height: SizeConfig.blockSizeHorizontal! * 1),
                    CustomText(
                      text: drivetext,
                      size: SizeConfig.blockSizeHorizontal! * 1.1,
                      color: AppColors.blackcolors,
                      weight: FontWeight.w400,
                    ),
                    SizedBox(height: SizeConfig.blockSizeHorizontal! * 1),
                    Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.drivelink,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: CustomText(
                          text: link,
                          size: SizeConfig.blockSizeHorizontal! * 1.1,
                          color: AppColors.blackcolors,
                          weight: FontWeight.w400,
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
