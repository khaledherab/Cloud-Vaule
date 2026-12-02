import 'package:get/instance_manager.dart';
import 'package:notes/controller/addnotesController.dart';
import 'package:notes/controller/editenotecontroller.dart';
import 'package:notes/controller/homeController.dart';
import 'package:notes/controller/logincontroller.dart';
import 'package:notes/controller/signupcontroller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.put(AddNoteController());
    Get.lazyPut(() => EditNoteController(), fenix: true);
    Get.put(LoginController());
    Get.put(SignUpController());
  }
}
