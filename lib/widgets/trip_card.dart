import 'dart:io';
import 'package:intl/intl.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/model/trip_model.dart';

Widget tripCard(TripModel data){
  String formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(data.startDateTime);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
    child: Container(

      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Color(0xffBBBBBB),
            offset: Offset(0.0, 1.0), //(x,y)
            blurRadius: 6.0,
          ),
        ],
      ),
      child: Column(

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(
                  Radius.circular(50)
                ),
                child: Image.file(
                  File(data.imageList[0].path),
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Trip ID #${data.tId}",style: GoogleFonts.sourceSans3(
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),),
                  Row(
                    children: [
                      Icon(Icons.access_time,color: Colors.blue,),
                      SizedBox(width: 8,),
                      Text("Start Time : $formattedDate",style: GoogleFonts.sourceSans3(
                        fontSize: 12,color: Color(0xff5A5A5A)
                      ),)
                    ],
                  )
                ],
              ),
              Icon(Icons.arrow_forward_ios)
            ],
          ),
          SizedBox(height: 10,),
          DottedLine(
            direction: Axis.horizontal,
            alignment: WrapAlignment.center,
            lineLength: double.infinity,
            lineThickness: 2.0,
            dashLength: 6.0,
            dashColor: Color(0xffBBBBBB),
            dashRadius: 0.0,
            dashGapLength: 4.0,
            dashGapColor: Colors.white,
            dashGapRadius: 0.0,
          ),
          SizedBox(height: 30,),
          Row(
            children: [
              Image.asset("assets/icons/subway_title.png",height: 20,width: 20,),
              SizedBox(width: 20,),
              Text(data.title,style: GoogleFonts.sourceSans3(
                fontSize: 15,
                fontWeight: FontWeight.bold
              ),)
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Image.asset("assets/icons/proicons_note.png",height: 30,width: 30,),
              SizedBox(width: 10,),
              Expanded(
                child: Text(data.note,style: GoogleFonts.sourceSans3(
                    fontSize: 12
                ),maxLines: 2,overflow: TextOverflow.ellipsis),
              )
            ],
          ),
          SizedBox(height: 20,),
          Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xffB10000),
              borderRadius: BorderRadius.all(Radius.circular(10))
            ),
            child: Center(
              child: Text("End Trip",style: GoogleFonts.sourceSans3(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white
              ),),
            ),
          )
        ],
      ),
    ),
  );
}