import 'package:calculator/Controller/AcswerController.dart';
import 'package:calculator/Models/MathModel.dart';
import 'package:get/get.dart';

class MathModelController extends GetxController{

  var mathnodet=MathModet("0", "0").obs;

  AnswerController answerController=Get.put(AnswerController());

  numberchanges(String first,String second){
    mathnodet.value=MathModet(first, second);
    answerController.calculate(mathnodet.value);

  }



}


