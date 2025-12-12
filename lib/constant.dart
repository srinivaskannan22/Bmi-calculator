import 'package:flutter/material.dart';

Color activeColor = Colors.yellow;
Color inactiveColor = Colors.green;

const height_container = 60;

final bottomContainerColor = Colors.red;

final styling = TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 24,
  color: Colors.black,
);

final numberstyle=TextStyle(
  fontWeight: FontWeight.w900,
  fontSize: 50,
);

int sliderheight = 150;

int weight_person =50;

int age=20;

var bmiMessages = {
  'lean': 'You are underweight. It’s important to include nutritious, high-calorie foods in your diet. Consider consulting a healthcare professional.',

  'normal': 'Your BMI is in the normal range. Maintain a balanced diet and regular exercise to stay healthy.',

  'overweight': 'You are overweight. Incorporating regular exercise and mindful eating can help improve your health.',

  'obese': 'Your BMI indicates obesity. It is recommended to adopt a healthier lifestyle and consult a healthcare professional for guidance.'
};