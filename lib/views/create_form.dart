import 'dart:developer';
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:zappy_rider_demo/model/trip_model.dart';
import '../controllers/trip_data_controller.dart';
import '../utils/colorScheme.dart';

class CreateForm extends StatefulWidget {
  const CreateForm({super.key});

  @override
  State<CreateForm> createState() => _CreateFormState();
}

class _CreateFormState extends State<CreateForm> {
  final AppColorScheme mColor= AppColorScheme();
  final TripDataController tripDataController=Get.find<TripDataController>();
  final TextEditingController titleTextEditingController=TextEditingController();
  final TextEditingController noteTextEditingController=TextEditingController();


  final List<XFile> image=[];
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        image.add(XFile(pickedFile.path)) ;
      });
    }
  }

  Future<void> _captureImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        image.add(XFile(pickedFile.path)) ;
      });
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Container(
            height: 45.h,
            width: 45.h,
            decoration: BoxDecoration(
              color: mColor.mainColor.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: Colors.black54,
              ),
              onPressed: () {
                Get.back();
              },

            ),
          ),
        ),
        title: Text("Create Trip",style: GoogleFonts.sourceSans3(
          fontSize: 16.sp,
        ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Title",style: GoogleFonts.sourceSans3(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                  ),),
                  Text("*",style: GoogleFonts.sourceSans3(
                    color: Colors.red,
                    fontSize: 20
                  ),)
                ],
              ),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Color(0xffF8F8F8),
                  borderRadius: BorderRadius.all(
                    Radius.circular(10)
                  ),
                  border: Border.all(
                    width: 1,
                    color: Colors.black
                  )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                   style:  GoogleFonts.sourceSans3(color: Colors.black, fontSize: 15.sp),
                    controller: titleTextEditingController,
                    onChanged: (value){

                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text("Enter Title..."),
                      labelStyle: GoogleFonts.sourceSans3(
                        fontSize: 15,
                        color: Color(0xff777777)
                      )
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Row(
                children: [
                  Text("Note",style: GoogleFonts.sourceSans3(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                  ),),
                  Text("*",style: GoogleFonts.sourceSans3(
                      color: Colors.red,
                      fontSize: 20
                  ),)
                ],
              ),
              Container(
                height: 100,
                decoration: BoxDecoration(
                    color: Color(0xffF8F8F8),
                    borderRadius: BorderRadius.all(
                        Radius.circular(10)
                    ),
                    border: Border.all(
                        width: 1,
                        color: Colors.black
                    )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    maxLines: 5,
                    style:  GoogleFonts.sourceSans3(color: Colors.black, fontSize: 15.sp),
                    controller: noteTextEditingController,
                    onChanged: (value){

                    },
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text("Enter Note..."),
                        labelStyle: GoogleFonts.sourceSans3(
                            fontSize: 15,
                            color: Color(0xff777777)
                        )
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Text("Minimum 50 characters required",style: GoogleFonts.sourceSans3(
                  fontSize:15,
                color: Color(0xffB5B5B5)
              ),),


              SizedBox(height: 30,),
              Row(
                children: [
                  Text("Click Photo Of Your Parcel",style: GoogleFonts.sourceSans3(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                  ),),
                  Text("*",style: GoogleFonts.sourceSans3(
                      color: Colors.red,
                      fontSize: 20
                  ),)
                ],
              ),
              SizedBox(height: 30,),
              image.isNotEmpty
                  ? SizedBox(
                height: 100,
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10,);
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: image.length+1,
                  itemBuilder: (context, index) {
                    if(index==image.length){
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 2.5),
                        height: 100,
                        width: 100,
                        child: DottedBorder(
                          
                          color: const Color(0xff9C9999),
                          strokeWidth: 2,
                          dashPattern: [8, 4],
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(10),
                          child: GestureDetector(
                            onTap: (){
                              _pickImageFromGallery();
                            },
                            child: Center(
                              child: Container(
                                width: 100,
                                height: 50,
                                alignment: Alignment.center,
                                child: Image.asset(
                                  "assets/icons/add_image.png",

                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                                clipBehavior: Clip.none,
                                children:[
                                  Image.file(
                                    File(image[index].path),
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    bottom: 55,
                                    left: 60,
                                    child: IconButton(
                                        onPressed: (){

                                          setState(() {
                                            image.removeAt(index);
                                          });

                                        }, icon: Icon(Icons.cancel,color: Colors.white,)),
                                  )
                                ]
                            ),
                          ),

                        ]
                    );
                  },
                ),)
              : Center(
                child: GestureDetector(
                  onTap: (){
                    _captureImageFromCamera();
                  },
                  child: DottedBorder(
                    color: Color(0xff9C9999), // Color of the dashed line
                    strokeWidth: 2, // Thickness of the dashed line
                    dashPattern: [8, 4], // Pattern of dashes and spaces (e.g., 8 pixels dash, 4 pixels space)
                    borderType: BorderType.RRect, // Shape of the border (e.g., rectangular with rounded corners)
                    radius: Radius.circular(10), // Radius for rounded corners if BorderType.RRect is used
                    child: Container(
                      width: 239,
                      height: 152,
                      alignment: Alignment.center,
                      child: Image.asset("assets/icons/camera.png",height: 50,width: 50,),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30,),
                 Center(
                  child: image.isNotEmpty ? GestureDetector(
                    onTap: (){
                      if(titleTextEditingController.text.isEmpty || noteTextEditingController.text.length < 50){
                        Get.snackbar("Error", "Please Enter vaild title and at least 50 characters in the note.");
                      }else{
                        tripDataController.incrementId();
                        tripDataController.tripData.add(
                            TripModel(
                              title: titleTextEditingController.text,
                              imageList: image,
                              tId: tripDataController.tId.value.toString(),
                              note: noteTextEditingController.text,
                              startDateTime: DateTime.now(),
                            )
                        );
                        Get.back();
                      }

                    },
                    child: Container(
                      height: 44,
                      width: 239,
                      decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.all(Radius.circular(10))
                      ),
                      child: Center(
                        child: Text("Create Trip",style: GoogleFonts.sourceSans3(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold
                        ),),
                      ),
                    ),
                  ):GestureDetector(
                    onTap: (){
                      _captureImageFromCamera();
                    },
                    child: Container(
                      height: 44,
                      width: 239,
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.all(Radius.circular(10))
                      ),
                      child: Center(
                        child: Text("Click Photo",style: GoogleFonts.sourceSans3(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold
                        ),),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
