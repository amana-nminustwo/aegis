import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import 'SubmittedTask/submitted_task_viewpage.dart';

class SubmittedTasksWidget extends StatelessWidget {
  final int index;
  final String title;
  final String description;

  const SubmittedTasksWidget({
    super.key,
    required this.index,
    required this.title,
    required this.description,
  });

  static const List<Color> backgroundColors = [
    Color(0XFFFFC2C3), // LOGO DESIGN
    Color(0XFFB2DFFF), // HOMEPAGE DESIGN
    Color(0XFFFFEDCF), // LOGIN DESIGN
    Color(0XFFC9ADFF), // PROFILE DESIGN
    Color(0XFFC1FDFF), // NAVBAR DESIGN
    Color(0XFFFBC1FF), // NOTIFICATION DESIGN
    Color(0XFFC2FFDA), // DASHBOARD DESIGN
  ];

  static const List<Color> titleColors = [
    Color(0XFFF03E41), // LOGO DESIGN
    Color(0XFF2AA6F4), // HOMEPAGE DESIGN
    Color(0XFFFEA04E), // LOGIN DESIGN
    Color(0XFFCD54F8), // PROFILE DESIGN
    Color(0XFF27D2C4), // NAVBAR DESIGN
    Color(0XFFF34FFF), // NOTIFICATION DESIGN
    Color(0XFF44F03E), // DASHBOARD DESIGN
  ];

  Color getBackgroundColorForIndex(int index) =>
      backgroundColors[index % backgroundColors.length];
  Color getTitleColorForIndex(int index) =>
      titleColors[index % titleColors.length];

  @override
  Widget build(BuildContext context) {
    final bgColor = getBackgroundColorForIndex(index);
    final titleColor = getTitleColorForIndex(index);

    return GestureDetector(
      onTap: () {
        Get.to(() => SubmittedTaskDetailPage(
          title: title,
          description: description,
          backgroundColor: bgColor,
          timeContainerColor: titleColor,
        ));
      },

      child: Container(
        height: 177,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(2),
          border: const Border(
            top: BorderSide(color: Colors.black, width: 2),
            left: BorderSide(color: Colors.black, width: 2),
            right: BorderSide(color: Colors.black, width: 4),
            bottom: BorderSide(color: Colors.black, width: 4),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Stack(
            children: [
              const Positioned(
                right: -5,
                top: -5,
                child: Icon(Icons.north_east_outlined,
                    size: 21, color: Colors.black),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Wilker',
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: titleColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: Text(
                      description,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.black,
                        height: 1.3,
                      ),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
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
}
