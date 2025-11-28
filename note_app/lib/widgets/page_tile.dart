import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PageTile extends StatelessWidget {
  final IconData? icondata;
  final String? text;
  final Color? iconcolor;
  final void Function()? ontapAction;
  final Color? tilecolor;
  final Color? textColor;


  const PageTile({super.key, this.icondata,this.text, this.iconcolor, this.ontapAction, this.tilecolor, this.textColor});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(color:tilecolor ??Colors.white,
        borderRadius: BorderRadius.circular(8.r)),
        child: ListTile(
          horizontalTitleGap: 30.w,
          leading: Icon(icondata ??Icons.calendar_month_rounded, color: iconcolor ??Colors.grey,),
          tileColor: tilecolor?? Colors.white,
          textColor: textColor ?? const Color.fromARGB(255, 209, 54, 116),
          title: Text(text ?? "Sunday,9 November, 2025",style: GoogleFonts.raleway(
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp,
                ),),
          onTap: ontapAction,
          ),
      );
  }
}