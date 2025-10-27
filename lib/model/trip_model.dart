
import 'package:image_picker/image_picker.dart';

class TripModel{
  late String title;
  late String note;
  late List<XFile> imageList;
  late String tId;
  late DateTime startDateTime;

  TripModel({
    required this.title,
    required this.imageList,
    required this.tId,
    required this.note,
    required this.startDateTime
  });
}

