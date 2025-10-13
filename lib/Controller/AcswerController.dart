import 'package:calculator/Models/MathModel.dart';
import 'package:get/get.dart';

class AnswerController extends GetxController {
  var answer = 0.obs;

  int get FinalAnswer => answer.value;

  calculate(MathModet mathModet) {
    String first = mathModet.farstnumber.trim();
    String second = mathModet.senondnumber.trim();

    if (first.isEmpty || second.isEmpty) {
      Get.snackbar("Error", "Please enter both numbers");
      return;
    }

    try {
      int num1 = int.parse(first);
      int num2 = int.parse(second);
      answer.value = num1 + num2;
    } catch (e) {
      Get.snackbar("Invalid Input", "Please enter valid numbers only");
      print("Error parsing numbers: $e");
      answer.value = 0;
    }
  }
}
