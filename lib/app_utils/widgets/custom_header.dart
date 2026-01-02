import 'package:flutter/material.dart';
import 'package:nxl_task/app_utils/color_palette.dart';

class CustomHeader extends StatelessWidget {
  final String heading;
  final String subheading;
  const CustomHeader(
      {super.key, required this.heading, required this.subheading});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 185,
      color: ColorPalette.blue4,
      child: Stack(
        children: [
          Positioned(
            top: -95,
            left: -45,
            child: Container(
              width: 275,
              height: 275,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorPalette.blue2.withOpacity(0.8),
              ),
            ),
          ),
          Positioned(
            top: -120,
            left: -70,
            child: Container(
              width: 270,
              height: 270,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorPalette.blue3.withOpacity(0.9),
              ),
            ),
          ),
          heading == 'Register'
              ? Positioned(
                  left: 10,
                  top: 10,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CircleAvatar(
                      backgroundColor: ColorPalette.blueGrey.withOpacity(0.6),
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: ColorPalette.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ))
              : SizedBox(),
          Positioned(
            left: 10,
            top: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  heading,
                  style: TextStyle(
                    color: ColorPalette.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subheading,
                  style: TextStyle(color: ColorPalette.grey, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
