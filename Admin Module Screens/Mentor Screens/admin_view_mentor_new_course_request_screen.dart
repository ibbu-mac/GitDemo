// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constants/app_colors.dart';
import '../../../Constants/asset_constants.dart';
import '../../../Helper/size_config.dart';
import '../../../widgets/custom_text.dart';
// import 'package:northgateapp/Constants/constants.dart';
// import 'package:northgateapp/Helper/size_config.dart';
// import 'package:northgateapp/widgets/custom_text.dart';

// class AdminViewMentorNewCourseRequestScreen extends StatefulWidget {
//   const AdminViewMentorNewCourseRequestScreen({super.key});

//   @override
//   State<AdminViewMentorNewCourseRequestScreen> createState() => _AdminViewMentorNewCourseRequestScreenState();
// }

// class _AdminViewMentorNewCourseRequestScreenState extends State<AdminViewMentorNewCourseRequestScreen> {
//   bool _showMentorTrainingModules = false;

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return Scaffold(
//       body: Container(
//         margin: EdgeInsets.symmetric(
//             horizontal: SizeConfig.blockSizeHorizontal! * 2,
//             vertical: SizeConfig.blockSizeHorizontal! * 1.3),
//         height: SizeConfig.blockSizeHorizontal! * 100,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CustomText(
//               text: 'Mentor New Course Request',
//               size: SizeConfig.blockSizeHorizontal! * 2.2,
//               weight: FontWeight.w700,
//               color: AppColors.starblack,
//             ),
//             SizedBox(height: SizeConfig.blockSizeHorizontal! * 1),
//             Container(
//               height: SizeConfig.blockSizeHorizontal! * 3,
//               padding: EdgeInsets.symmetric(
//                   horizontal: SizeConfig.blockSizeHorizontal! * 1.3),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 color: AppColors.lightwhite,
//                 border: Border.all(
//                   color: AppColors.verticaldivider,
//                 ),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CupertinoButton(
//                     padding: EdgeInsets.all(0),
//                     onPressed: () {
//                       setState(() {
//                         _showMentorTrainingModules = true;
//                       });
//                     },
//                     child: CustomText(
//                       text: 'Pending Request (12)',
//                       weight: FontWeight.w600,
//                       size: SizeConfig.blockSizeHorizontal! * 1.1,
//                       color: _showMentorTrainingModules
//                           ? AppColors.buttonviolet
//                           : AppColors.textgrey,
//                     ),
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                   Container(
//                     height: SizeConfig.blockSizeHorizontal! * 9,
//                     width: 1,
//                     color: AppColors.verticaldivider,
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                   CupertinoButton(
//                     padding: EdgeInsets.all(0),
//                     onPressed: () {
//                       setState(() {
//                         _showMentorTrainingModules = false;
//                       });
//                     },
//                     child: CustomText(
//                       text: 'Closed Request (0)',
//                       weight: FontWeight.w600,
//                       size: SizeConfig.blockSizeHorizontal! * 1,
//                       color: _showMentorTrainingModules
//                           ? AppColors.textgrey
//                           : AppColors.buttonviolet,
//                     ),
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                   Container(
//                     height: SizeConfig.blockSizeHorizontal! * 9,
//                     width: 1,
//                     color: AppColors.verticaldivider,
//                   ),
//                   SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
//                   CupertinoButton(
//                     padding: EdgeInsets.all(0),
//                     onPressed: () {
//                       setState(() {
//                         _showMentorTrainingModules = true;
//                       });
//                     },
//                     child: CustomText(
//                       text: 'Rejected Request (2)',
//                       weight: FontWeight.w600,
//                       size: SizeConfig.blockSizeHorizontal! * 1.1,
//                       color: _showMentorTrainingModules
//                           ? AppColors.buttonviolet
//                           : AppColors.textgrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: SizeConfig.blockSizeHorizontal! * 1),
//             Expanded(child: RequestPage()),
//           ],
//         ),
//       ),
//     );
//   }
// }

class RequestPage extends StatefulWidget {
  @override
  _RequestPageState createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  final List<String> requests = [
    'Request by : Vinayak Mahadev\n5 May 2024, 12 : 30 pm\nI hope this message finds you well. I am writing to request an extension on [assignment/project] due to [reason]. I would greatly appreciate your understanding and assistance. Please let me know if any additional information is needed.',
   
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(8.0),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: SizeConfig.blockSizeHorizontal!*0.8),
          child: RequestCard(request: requests[index]),
        );
      },
    );
  }
}

class RequestCard extends StatelessWidget {
  final String request;

  RequestCard({required this.request});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.blockSizeHorizontal! * 12,
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal! * 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(AssetsConstants.studentimagefinal),
            radius: 30.0,
          ),
          SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
          Container(
            height: SizeConfig.blockSizeHorizontal! * 17,
            decoration: BoxDecoration(
              color: AppColors.primary,
              border: Border.all(
                color: AppColors.drivelink,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            width: SizeConfig.blockSizeHorizontal! * 43,
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal! * 0.8),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: request.split('\n')[0],
                          weight: FontWeight.w700,
                          size: SizeConfig.blockSizeHorizontal! * 1.2,
                          color: AppColors.blackcolors,
                        ),
                        CustomText(
                          text: request.split('\n')[1],
                          weight: FontWeight.w700,
                          size: SizeConfig.blockSizeHorizontal! * 1.2,
                          color: AppColors.blackcolors,
                        ),
                      ],
                    ),
          SizedBox(height: SizeConfig.blockSizeHorizontal!*1,),
                     CustomText(
                      text: 'Course he is requesting to teach and undertake students',
                      size: SizeConfig.blockSizeHorizontal!*1.2,
                      weight: FontWeight.w700,
                      color: AppColors.blackcolors,
                     ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*1,vertical: SizeConfig.blockSizeHorizontal!*1),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.blackcolors,
                          width: 1
                        ),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*1,vertical: SizeConfig.blockSizeHorizontal!*0.5),
                              decoration: BoxDecoration(
                                color: AppColors.buttonviolet,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: CustomText(
                                text: 'Sat Maths',
                                size: SizeConfig.blockSizeHorizontal!*1,
                                weight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: SizeConfig.blockSizeHorizontal!*0.7,),
                             Container(
                              padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*1,vertical: SizeConfig.blockSizeHorizontal!*0.5),
                              decoration: BoxDecoration(
                                color: AppColors.buttonviolet,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: CustomText(
                                text: 'Sat Science',
                                size: SizeConfig.blockSizeHorizontal!*1,
                                weight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            )
                          ],
                         ),
                         SizedBox(height: SizeConfig.blockSizeHorizontal!*0.5,),
                           Container(
                              padding: EdgeInsets.symmetric(horizontal: SizeConfig.blockSizeHorizontal!*1,vertical: SizeConfig.blockSizeHorizontal!*0.5),
                              decoration: BoxDecoration(
                                color: AppColors.buttonviolet,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: CustomText(
                                text: 'Coach Request',
                                size: SizeConfig.blockSizeHorizontal!*1,
                                weight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: SizeConfig.blockSizeHorizontal! * 1),
          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.drivelink, width: 2),
                ),
                child: CupertinoButton(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  ),
                  onPressed: () {},
                  child: CustomText(
                    text: 'Accept Request',
                    size: SizeConfig.blockSizeHorizontal! * 1.2,
                    weight: FontWeight.w400,
                    color: AppColors.blackcolors,
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.blockSizeHorizontal! * 1),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.drivelink, width: 2),
                ),
                child: CupertinoButton(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.blockSizeHorizontal! * 1,
                  ),
                  onPressed: () {},
                  child: CustomText(
                    text: 'Reject Request',
                    size: SizeConfig.blockSizeHorizontal! * 1.2,
                    weight: FontWeight.w400,
                    color: AppColors.blackcolors,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
