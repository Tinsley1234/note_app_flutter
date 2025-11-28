import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.pink[500],
      // Colors.pink[700]
      body: SingleChildScrollView(
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 100),
          curve: Curves.linear,
          padding: EdgeInsets.fromLTRB(0.w, keyboardOpen? 50.h:130.h, 0.w, 0.h),
          child: Column(
            children: [
              Center(
                child: Text("Diary", style: GoogleFonts.calligraffitti(
                  fontWeight: FontWeight.w900,
                  fontSize: 80.sp,
                  color: Colors.white
                ),),
              ),
              SizedBox(height: 8.h,),
              Text("A collection of notes from your life", style: GoogleFonts.raleway(
                fontWeight: FontWeight.w400,
                fontSize: 12.sp,
                color: Colors.white,
                wordSpacing: 3.sp,
              ),),
                  
               Column(
                 children: [
                   AnimatedPadding(
                    duration: Duration(microseconds: 100),
                    curve: Curves.linear,
                     padding: EdgeInsets.fromLTRB(20.w, keyboardOpen?40.h:150.h, 20.w, 0.h),
                     child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                      color: Colors.white,
                      ),
                       child: TextField(
                        style: TextStyle(color: Colors.black, fontSize: 16),
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Enter Password',
                          hintStyle: GoogleFonts.raleway(color: Colors.grey,
                          fontWeight: FontWeight.w400,
                          fontSize: 15.sp,
                          ),
                          prefixIcon: Icon(Icons.kebab_dining, color: Colors.grey, size: 15.sp,),
                          border:InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 20.h),
                          focusedBorder:InputBorder.none,
                          // error: e
                        ),
                      ),
                     ),
                   ),

                  AnimatedPadding(
                    duration: Duration(microseconds: 100),
                    curve: Curves.linear,
                    padding: EdgeInsets.fromLTRB(0.w, keyboardOpen?40.h:138.h, 0.w, 0.h),
                    child: Button(text: "Unlock", onpressedValue: () {
                      Navigator.popAndPushNamed(context, "/home");
                    },),
                  ),
                  SizedBox(height: 4.h,),
                  Button(text: "Forgot Password", onpressedValue: () {
                    Navigator.popAndPushNamed(context, "/home");
                  },)
                 ],
               ),
          
            ],
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  final String text; 
  final void Function()? onpressedValue;
  const Button({super.key, required this.text, required this.onpressedValue});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onpressedValue,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black.withAlpha(80),
        elevation: 0,
        shape: LinearBorder(),
        minimumSize: Size(500.w, 55.h)
      ),
     child: Text(text, 
      style: GoogleFonts.raleway(
      fontWeight: FontWeight.w600,
      fontSize: 13.sp,
      color: Colors.white,
      wordSpacing: 3.sp,
    ),)
     );
  }
}