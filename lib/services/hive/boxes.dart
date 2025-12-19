import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:hive/hive.dart';


class Boxes  {
  static Box<UserModel> getData()  => Hive.box('users') ;


  // final data = NotesModel(title: "title",
  //     description: "des") ;
  //
  // final box = Boxes.getData() ;
  // box.add(data) ;
}