import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_app/widgets/page_tile.dart';
import 'package:note_app/widgets/tile_file.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 199, 236),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 57, 54, 54),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("YourThoughts",  style: GoogleFonts.raleway(
          fontWeight: FontWeight.w600,
          fontSize: 15.sp,
          color: Colors.white,
          wordSpacing: 3.sp,
        ),),
        actions: [
          IconButton(onPressed: (){},
            icon:Icon(Icons.search), color: Colors.white,),
            SizedBox(width: 10.w,)
        ],
      ),
      drawer: Drawer( backgroundColor:Color.fromARGB(255, 46, 37, 37),
        child: Column(
          spacing: 10.h,
          children: [
            Padding(
              padding: EdgeInsets.only(top:30.h),
              child: Container(height: 150.h, width: 500.w,
              padding: EdgeInsets.fromLTRB(30.w, 40.h, 30.w, 10.h),
              color: Colors.pink[800], 
              child:  Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    spacing: 10.w,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white, 
                          borderRadius: BorderRadius.circular(100.r)
                        ),
                        child: Icon(Icons.person, color: Colors.pink[800], size: 70.sp,)),
                        SizedBox(width: 10.w,),
                        ElevatedButton(onPressed: (){}, 
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(80.w, 40.h),
                          backgroundColor: Colors.transparent
                        ),
                        child: Text("Account",  style: GoogleFonts.raleway(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          color: Colors.white,))),
                    ],),
                    SizedBox(height: 10.h,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("sobula07@gmail.com",  style: GoogleFonts.raleway(
                          fontWeight: FontWeight.w300,
                          fontSize: 15.sp,
                          color: Colors.white,),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,),
                      ],
                    )
                ],
              ),
              
              ),
            ),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.lock, iconcolor: Colors.amber, text: "Codelock", textColor: Colors.white),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.palette, iconcolor: Colors.amber, text: "Colors and style", textColor: Colors.white),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.phonelink_ring_rounded, iconcolor: Colors.amber, text: "Reminder", textColor: Colors.white),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.file_open_sharp, iconcolor: Colors.amber, text: "Export", textColor: Colors.white),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.star, iconcolor: Colors.amber, text: "Rate and review", textColor: Colors.white),
            PageTile(tilecolor: Colors.transparent, icondata: Icons.share, iconcolor: Colors.amber, text: "Recommend to a friend", textColor: Colors.white),


          ],
        ),
      ),
      body: ListView.separated(
        itemCount: 4,
        itemBuilder: (context, index){
        return Tile();},
        separatorBuilder:(context, index) =>SizedBox(height: 2.h,), 
       ),
    );
  }
}