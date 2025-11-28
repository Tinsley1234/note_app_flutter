import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:note_app/widgets/header.dart';
import 'package:note_app/widgets/page_tile.dart';
import 'package:note_app/widgets/painter_lines.dart';
import 'package:note_app/widgets/tile_file.dart';

class ArtNotePage extends StatelessWidget {
  const ArtNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    double lineHeight = 16.0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        extendBodyBehindAppBar: true,
        // backgroundColor: Colors.pink[700],
        backgroundColor:Color.fromARGB(255, 46, 37, 37),
        body: Column(
          children: [
            Header(backonpressed: (){Navigator.popAndPushNamed(context, "/home");},),
            Expanded(
              child: SingleChildScrollView(
                child: Container(color: const Color.fromARGB(255, 245, 65, 137),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  children: [
                   PageTile(),
                   SizedBox(height: 10.h,),
                   PageTile(icondata: CupertinoIcons.pencil, text: "Training schedule",),
                   SizedBox(height: 10.h,),
                  Container(height: 480.h,  padding: EdgeInsets.symmetric(horizontal: 8.h,),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r), color: Colors.white,
                    ),
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size.infinite,
                        painter: NoteBookCustomLines(lineColor: const Color.fromARGB(255, 236, 223, 227), lineHeight: lineHeight.h),
                      ),
                      TextField(
                        maxLines: null,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                        border: InputBorder.none, 
                        contentPadding: EdgeInsets.symmetric(vertical: 16.0), 
                        hintText: 'Start writing...',
                        hintStyle: TextStyle(color:const Color.fromARGB(255, 209, 54, 116))
                        ),
                        style: TextStyle(
                          color:const Color.fromARGB(255, 209, 54, 116),
                          fontSize: 16.0, 
                          height: lineHeight/16 
                        ),)
                    ],
                  ),
                  )
                  
                  ],
                ),),
              ),
            )
        
          ],
        ),
      ),
    ));
  }
}


// Expanded(
//             child: ListView.separated(itemBuilder: (context, index) {
//               return Tile();
//             }, 
//             separatorBuilder: (context, index) => SizedBox(height: 7.h,), 
//             itemCount: 2),
//           )
