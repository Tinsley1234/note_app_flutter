import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Header extends StatelessWidget {
  final void Function()? backonpressed;
  final void Function()? checkonpressed;
  final void Function()? menuonpressed;


  const Header({super.key, this.backonpressed, this.checkonpressed, this.menuonpressed});

  @override
  Widget build(BuildContext context) {
    return Container(width: double.infinity, height: 75.h,
       padding: EdgeInsets.only(left: 10.w, top:0.h, right:10.w),
       color: Colors.black,
       child: Column(
         children: [
          Container(color: Color.fromARGB(255, 46, 37, 37), height: 28.h, width: double.infinity,),
           SizedBox(height: 8.h,),
           Row(
            children: [
              IconButton(onPressed: backonpressed, icon: Icon(Icons.arrow_back), color: Colors.white,),
              SizedBox(width: 15.w,),
              Text("Write note", style: GoogleFonts.raleway(
              fontWeight: FontWeight.w600,
              fontSize: 15.sp,
              color: Colors.white,
              wordSpacing: 3.sp,
            ),),
              // Spacer(flex: 4,),
              SizedBox(width: 130.w,),
              // IconButton(onPressed: (){}, icon: Icon(Icons.emoji_emotions_outlined, color: Colors.white,)),
              // SizedBox(width: 10.w,),
              IconButton(onPressed: checkonpressed, icon: Icon(Icons.check, color: Colors.white,),),
              // SizedBox(width: 8.w,),
              IconButton(onPressed: menuonpressed, icon: Icon(Icons.more_vert_sharp, color: Colors.white,),),
              
            ],
           ),
         ],
       ),
    );
  }
}