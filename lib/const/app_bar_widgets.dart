import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:temp/const/colors.dart';
import 'package:temp/const/common_widgets.dart';
import 'package:temp/const/svg_images.dart';

Widget appBarTitle(String title) {
  return text(
    text: title,
    color: AppColor.black,
    fontFamily: GoogleFonts.urbanist(fontWeight: FontWeight.w500).fontFamily,
    size: 18,
  );
}

class AppBarBackButton extends StatelessWidget {
  const AppBarBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: SvgPicture.string(SvgCodes.backPopArrowIcon),
      ),
    );
  }
}
