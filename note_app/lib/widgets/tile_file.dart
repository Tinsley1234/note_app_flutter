import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Tile extends StatelessWidget {
  const Tile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.calendar_month, color: Colors.blue[300],),
      title: Text("Note name", style: GoogleFonts.raleway(
        fontWeight: FontWeight.w600,
        fontSize: 15.sp,
        color:const Color.fromARGB(255, 149, 6, 70),
      )),
      subtitle: Text("Note text", 
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.raleway(
        fontWeight: FontWeight.w500,
        fontSize: 11.sp,
        color:const Color.fromARGB(255, 149, 6, 70),
      )),
      tileColor: Colors.white,
      onTap: (){Navigator.popAndPushNamed(context, "/notepage");},
    );
  }
} 