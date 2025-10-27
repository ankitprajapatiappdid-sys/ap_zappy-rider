import 'dart:io';
import 'package:intl/intl.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/model/trip_model.dart';

Widget closedTripCard(TripModel data){
  String formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(data.startDateTime);
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
    child: Container(

      padding: EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
              SizedBox(width: 20,),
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
                      Image.asset("assets/icons/dish_done.png",height: 20,width: 20,),
                      SizedBox(width: 8,),
                      Text(data.title,style: GoogleFonts.sourceSans3(
                          fontSize: 12,color: Color(0xff5A5A5A)
                      ),)
                    ],
                  )
                ],
              ),
              Spacer(),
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
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.green,
                    width: 4,
                  ),
                )
              ),
              SizedBox(width: 20,),
              Text("Start Time : $formattedDate",style: GoogleFonts.sourceSans3(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                color: Color(0xff5A5A5A)
              ),),
              SizedBox(width: 20,),
              Container(
                  width: 50,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Color(0xff2563EB).withOpacity(.17),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10)
                    ),
                    shape: BoxShape.rectangle,
                    border: Border.all(
                      color: Color(0xff2563EB),
                      width: 1,
                    ),
                  ),
                child: Center(
                  child: Text("5.5 Km",style: GoogleFonts.sourceSans3(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff2563EB)
                  ),),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0,top: 10),
            child: DottedLine(
              direction: Axis.vertical,
              alignment: WrapAlignment.center,
              lineLength: 30,
              lineThickness: 2.0,
              dashLength: 6.0,
              dashColor: Color(0xffBBBBBB),
              dashRadius: 0.0,
              dashGapLength: 4.0,
              dashGapColor: Colors.white,
              dashGapRadius: 0.0,
            ),
          ),
          Row(
            children: [
              Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.red,
                      width: 4,
                    ),
                  )
              ),
              SizedBox(width: 20,),
              Expanded(
                child: Text("End Time : $formattedDate",style: GoogleFonts.sourceSans3(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff5A5A5A)
                ),),
              )
            ],
          ),
          SizedBox(height: 20,),

        ],
      ),
    ),
  );
}