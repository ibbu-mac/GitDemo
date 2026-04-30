// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace

import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/size_config.dart';

// import 'package:northgateapp/widgets/custom_text.dart';

import '../../../Constants/app_colors.dart';
import '../../../Constants/asset_constants.dart';
import '../../../Helper/routes.dart';
import '../../../Helper/size_config.dart';
import '../../../widgets/custom_text.dart';

class AdminViewAllRequestScreen extends StatefulWidget {
  const AdminViewAllRequestScreen({super.key});

  @override
  State<AdminViewAllRequestScreen> createState() =>
      _AdminViewAllRequestScreenState();
}

class _AdminViewAllRequestScreenState extends State<AdminViewAllRequestScreen> {
  bool _showMentorTrainingModules = false;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(
            horizontal: SizeConfig.blockSizeHorizontal! * 2,
            vertical: SizeConfig.blockSizeHorizontal! * 1.3),
        height: SizeConfig.blockSizeHorizontal! * 100,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: 'Request',
                    size: SizeConfig.blockSizeHorizontal! * 2.2,
                    weight: FontWeight.w700,
                    color: AppColors.starblack,
                  ),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: 'Hi, ',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: SizeConfig.blockSizeHorizontal! * 2,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: 'Admin',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize:
                                          SizeConfig.blockSizeHorizontal! * 2,
                                      color: AppColors.blackcolors),
                                ),
                              ],
                            ),
                          ),
                          CustomText(
                            text: 'Welcome to NorthGate',
                            size: SizeConfig.blockSizeHorizontal! * 2,
                            weight: FontWeight.w400,
                          ),
                          SizedBox(width: 8),
                        ],
                      ),
                      CircleAvatar(
                        backgroundImage: AssetImage(
                          AssetsConstants.mentorimagecalendar,
                        ),
                        radius: 35,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: SizeConfig.blockSizeHorizontal! * 1,
              ),
              RequestSection(),
              SizedBox(
                height: SizeConfig.blockSizeHorizontal! * 1,
              ),
              CustomText(
                text: 'Analytics',
                size: SizeConfig.blockSizeHorizontal! * 2.2,
                weight: FontWeight.w700,
                color: AppColors.starblack,
              ),
              SizedBox(
                height: SizeConfig.blockSizeHorizontal! * 1,
              ),
              AnalyticsSection()
            ],
          ),
        ),
      ),
    );
  }
}

class RequestSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primary,
      ),
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal! * 1.6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Routes.adminStudentGeneralRequestScreen,
                  );
                },
                child: RequestItem(title: 'Student General', count: '20')),
            Container(
              width: SizeConfig.blockSizeHorizontal! * 0.1,
              height: SizeConfig.blockSizeVertical! * 8,
              color: AppColors.blackcolors,
              margin: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  vertical: SizeConfig.blockSizeVertical! * 1),
            ),
            GestureDetector(
                onTap: () {
                  //       Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => StudentGeneralRequest()),
                  // );
                },
                child: RequestItem(title: 'Mentor General', count: '02')),
            Container(
              width: SizeConfig.blockSizeHorizontal! * 0.1,
              height: SizeConfig.blockSizeVertical! * 8,
              color: AppColors.blackcolors,
              margin: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  vertical: SizeConfig.blockSizeVertical! * 1),
            ),
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Routes.adminChanageOfMentorRequestScreen,
                  );
                },
                child: RequestItem(title: 'Change of Mentor', count: '04')),
            Container(
              width: SizeConfig.blockSizeHorizontal! * 0.1,
              height: SizeConfig.blockSizeVertical! * 8,
              color: AppColors.blackcolors,
              margin: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  vertical: SizeConfig.blockSizeVertical! * 1),
            ),
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Routes.adminReassignStudentRequestScreen,
                  );
                },
                child: RequestItem(title: 'Reassign Student', count: '02')),
            Container(
              width: SizeConfig.blockSizeHorizontal! * 0.1,
              height: SizeConfig.blockSizeVertical! * 8,
              color: AppColors.blackcolors,
              margin: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  vertical: SizeConfig.blockSizeVertical! * 1),
            ),
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Routes.adminMentorNewCourseRequestScreen,
                  );
                },
                child:
                    RequestItem(title: 'Mentor Course Request', count: '02')),
            Container(
              width: SizeConfig.blockSizeHorizontal! * 0.1,
              height: SizeConfig.blockSizeVertical! * 8,
              color: AppColors.blackcolors,
              margin: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  vertical: SizeConfig.blockSizeVertical! * 1),
            ),
            RequestItem(title: 'Invoice Request', count: '02'),
          ],
        ),
      ),
    );
  }
}

class RequestItem extends StatelessWidget {
  final String title;
  final String count;

  const RequestItem({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: count,
          size: SizeConfig.blockSizeHorizontal! * 2.3,
          weight: FontWeight.w600,
          color: AppColors.blackcolors,
        ),
        SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.8),
        CustomText(
          text: title,
          size: SizeConfig.blockSizeHorizontal! * 1,
          weight: FontWeight.w600,
          color: AppColors.generaltext,
        ),
      ],
    );
  }
}

class AnalyticsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopEnrollingCourses(),
          SizedBox(
            width: SizeConfig.blockSizeHorizontal! * 1,
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.primary,
              ),
              child: Padding(
                padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal! * 1.6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  //mainAxisSize: MainAxisSize.min,
                  children: [
                    Analyticsitem(title: 'Available courses', count: '03'),
                    Container(
                      width: SizeConfig.blockSizeHorizontal! * 0.1,
                      height: SizeConfig.blockSizeVertical! * 8,
                      color: AppColors.blackcolors,
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.blockSizeHorizontal! * 1,
                          vertical: SizeConfig.blockSizeVertical! * 1),
                    ),
                    Analyticsitem(title: 'Total Mentors', count: '12'),
                    Container(
                      width: SizeConfig.blockSizeHorizontal! * 0.1,
                      height: SizeConfig.blockSizeVertical! * 8,
                      color: AppColors.blackcolors,
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.blockSizeHorizontal! * 1,
                          vertical: SizeConfig.blockSizeVertical! * 1),
                    ),
                    Analyticsitem(title: 'Active Students', count: '60'),
                    Container(
                      width: SizeConfig.blockSizeHorizontal! * 0.1,
                      height: SizeConfig.blockSizeVertical! * 8,
                      color: AppColors.blackcolors,
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.blockSizeHorizontal! * 1,
                          vertical: SizeConfig.blockSizeVertical! * 1),
                    ),
                    Analyticsitem(title: 'Upcoming', count: '60'),
                    Container(
                      width: SizeConfig.blockSizeHorizontal! * 0.1,
                      height: SizeConfig.blockSizeVertical! * 8,
                      color: AppColors.blackcolors,
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.blockSizeHorizontal! * 1,
                          vertical: SizeConfig.blockSizeVertical! * 1),
                    ),
                    Analyticsitem(title: 'Alumni', count: '100'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopEnrollingCourses extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConfig.blockSizeHorizontal! * 33,
      width: SizeConfig.blockSizeHorizontal! * 41,
      decoration: BoxDecoration(
          color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: 'Top Enrolling Courses',
                    size: SizeConfig.blockSizeHorizontal! * 1.4,
                    weight: FontWeight.w600,
                    color: AppColors.blackcolors,
                  ),
                  Row(
                    children: [
                      // CupertinoButton(
                      //     child: CustomText(
                      //       text: '28 days',
                      //       size: SizeConfig.blockSizeHorizontal! * 1.1,
                      //       weight: FontWeight.w600,
                      //       color: AppColors.blackcolors,
                      //     ),
                      //     onPressed: () {}),
                      CupertinoButton(
                          child: CustomText(
                            text: 'ALL',
                            size: SizeConfig.blockSizeHorizontal! * 1.1,
                            weight: FontWeight.w600,
                            color: AppColors.generaltext,
                          ),
                          onPressed: () {}),
                    ],
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.blockSizeHorizontal! * 1.0),
              TopOngoingCourseCard(
                title: 'SAT - MATH',
                progress: 7,
                total: 22,
                progressColor: AppColors.violetcolor,
                mentor: '',
                textcolor: AppColors.blackcolors,
                enrolltext: '200 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'SAT - SCIENCE',
                progress: 4,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '120 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'Coach - US',
                progress: 3,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '50 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'Coach Eru',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'NFBD Special',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'Coach - US',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'SAT - English',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24 Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'SAT - English',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24Enrolls',
              ),
              TopOngoingCourseCard(
                title: 'SAT - English',
                progress: 2,
                total: 22,
                progressColor: AppColors.redprogress,
                mentor: '',
                textcolor: AppColors.satmathtopenrolling,
                enrolltext: '24Enrolls',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TopOngoingCourseCard extends StatelessWidget {
  final String title;
  final int progress;
  final int total;
  final Color progressColor;
  final String mentor;
  final Color textcolor;
  final String enrolltext;

  TopOngoingCourseCard({
    required this.title,
    required this.progress,
    required this.total,
    required this.progressColor,
    required this.mentor,
    required this.textcolor,
    required this.enrolltext,
  });

  @override
  Widget build(BuildContext context) {
    double percentage = (progress / total) * 100;

    return GestureDetector(
      onTap: () {
        // Navigator.of(context).pushNamed(
        //   Routes.studentIndividualCourseScreen,
        // );
        // showDialog(
        //   context: context,
        //   builder: (BuildContext context) {
        //     return IndividualCourseScreen();
        //   },
        // );
      },
      child: Container(
        height: SizeConfig.blockSizeVertical! * 9,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal! * 0.5,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    CustomText(
                      text: title,
                      weight: FontWeight.bold,
                      size: SizeConfig.blockSizeHorizontal! * 1.3,
                    ),
                    SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.3),
                    Row(
                      children: [
                        SizedBox(
                          width: SizeConfig.blockSizeHorizontal! * 22,
                          child: LinearProgressIndicator(
                            value: progress / total,
                            backgroundColor: Colors.grey[300],
                            color: progressColor,
                            minHeight: 9,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        SizedBox(width: SizeConfig.blockSizeHorizontal! * 2.3),
                        CustomText(
                          text: '${percentage.toStringAsFixed(0)}%',
                          size: SizeConfig.blockSizeHorizontal! * 0.9,
                          weight: FontWeight.bold,
                          color: progressColor,
                        ),
                        SizedBox(width: SizeConfig.blockSizeHorizontal! * 2.3),
                        CustomText(
                          text: enrolltext,
                          size: SizeConfig.blockSizeHorizontal! * 0.9,
                          weight: FontWeight.bold,
                          color: AppColors.enrollnumbers,
                        ),
                      ],
                    ),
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

class Analyticsitem extends StatelessWidget {
  final String title;
  final String count;

  const Analyticsitem({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: count,
          size: SizeConfig.blockSizeHorizontal! * 2.3,
          weight: FontWeight.w600,
          color: AppColors.blackcolors,
        ),
        SizedBox(height: SizeConfig.blockSizeHorizontal! * 0.8),
        CustomText(
          text: title,
          size: SizeConfig.blockSizeHorizontal! * 1,
          weight: FontWeight.w600,
          color: AppColors.generaltext,
        ),
      ],
    );
  }
}
