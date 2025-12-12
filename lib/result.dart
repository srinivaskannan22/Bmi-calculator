import 'dart:math';
import 'package:flutter/material.dart';
import 'package:untitled/constant.dart';
import 'smallwidget.dart';
import 'constant.dart';

enum bmi{
  lean,
  normal,
  overweight,
  obese
}

class Resultpage extends StatelessWidget {
  final int height;
  final int weight;

  const Resultpage({
    super.key,
    required this.height,
    required this.weight,
  });

  double calculateBMI() {
    return weight / pow(height / 100, 2);
  }

  String message_(double bmi) {
    if (bmi < 18.5) {
      return "You are underweight. Consider a nutritious diet to gain healthy weight.";
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return "Your BMI is normal. Maintain a balanced diet and regular exercise.";
    } else if (bmi >= 25 && bmi < 29.9) {
      return "You are overweight. Regular exercise and mindful eating can help.";
    } else {
      return "You are obese. Adopting healthier habits and consulting a doctor is recommended.";
    }
  }

  @override
  Widget build(BuildContext context) {
    double bmi = calculateBMI();
    String message =message_(bmi);

    return Scaffold(
      appBar: AppBar(
        title: Text("BMI RESULT"),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [

          Container(child: Text('Your Result',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50)),
            height: 90,
          ),
          Expanded(
            child: Center(
              child: SmallWidget(
                color: Colors.green,
                cardChild: Container(
                  child: Column(
                    children: [
                      Text('Overweight',style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.red
                      ),),
                      Text("BMI: ${bmi.toStringAsFixed(1)}",style: numberstyle,),
                      Text(message,style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  color: Colors.green,
                  width: double.infinity,
                  margin: EdgeInsets.all(10),
                ),
              ),
            )),

          // Expanded(
          //     child: Container(
          //       child: Center(
          //         child: Text(
          //           "BMI: ${bmi.toStringAsFixed(1)}",
          //           style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
          //         ),
          //       ),
          //
          //       color: Colors.green,
          //     )
          //
          // ),
          Container(
            child: Center(child: Text('Recalculate',style:TextStyle(fontWeight: FontWeight.bold,fontSize: 20))),
            color: Colors.red,
            width: double.infinity,
            height: 50,
          )
        ],
      )
    );
  }
}

