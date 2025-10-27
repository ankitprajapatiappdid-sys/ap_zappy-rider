import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../model/trip_model.dart';

class TripDataController extends GetxController{
  var tId = 1.obs;
  void incrementId(){
    tId.value++;
  }
  var tripData= <TripModel>[].obs ;
}