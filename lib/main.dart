import 'package:calculator/Controller/AcswerController.dart';
import 'package:calculator/Controller/MathModetController.dart';
import 'package:calculator/widget/CoustomTextField.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widget/ElvetedBt.dart';

void main() {
  runApp(GetMaterialApp(home: Home(), debugShowCheckedModeBanner: false));
}

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  TextEditingController textEditingControllerOne = TextEditingController();
  TextEditingController textEditingControllerTwo = TextEditingController();
  MathModelController mathModelController = MathModelController();
  AnswerController answerController = AnswerController();
  String firsvalue = "";
  String secondvalue = "";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.orange,
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                "${answerController.FinalAnswer}",
                style: TextStyle(
                  fontSize: 25.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 50.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Coustomtextfield(
                  sizev: MediaQuery.of(context).size,
                  editingController: textEditingControllerOne,
                ),
                Coustomtextfield(
                  sizev: MediaQuery.of(context).size,
                  editingController: textEditingControllerTwo,
                ),
              ],
            ),
            SizedBox(height: 50.0),
            GestureDetector(
              onTap: () {
                firsvalue = textEditingControllerOne.text;
                secondvalue = textEditingControllerTwo.text;

                mathModelController.numberchanges(firsvalue, secondvalue);
              },
              child: Elvetedbt(
                buttonText: "Calculate",
                size: MediaQuery.of(context).size,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
