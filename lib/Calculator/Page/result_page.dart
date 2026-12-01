import 'package:app2/core/colors.dart';
import 'package:flutter/material.dart';
class ResultPage extends StatelessWidget {
  final double bmiResult;

  const ResultPage({super.key, required this.bmiResult});

  String getFeedback(double bmi) {
    if (bmi < 18.5) {
      return'your body weight is lower than normal, try to eat more nutritious food 💪';
    } else if (bmi <= 24.9) {
      return 'your body weight is absolutely normal, good job 🎯';
    } else if (bmi <= 29.9) {
      return 'your body weight is slightly above normal, try to exercise more 🏃‍♂️';
    } else {
      return 'your body weight is significantly above normal, take care of your health ❤️';
    }
  }
  String getCheck(double bmi) {
    if (bmi < 18.5) {
      return'underweight';
    } else if (bmi <= 24.9) {
      return 'Normal';
    } else if (bmi <= 29.9) {
      return 'Overweight';
    } else {
      return '️Fat';
    }
  }
  Color getColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.green;
    } else if (bmi <= 24.9) {
      return Colors.yellow;
    } else if (bmi <= 29.9) {
      return Colors.orange;
    } else
      return Colors.red;
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,color: Colors.white,size: 28,),),),
      backgroundColor: Colors.black,
body: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text("your result",style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold),),
        Expanded(child:
        Padding(
          padding:  EdgeInsetsGeometry.all(16),
          child:
        Container(
          color: AppColors.backgroundColor,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text( getCheck(bmiResult),style: TextStyle(color: getColor(bmiResult),fontSize: 28,fontWeight: FontWeight.bold),),
              Text("${bmiResult.round()}",style: TextStyle(color: Colors.white,fontSize: 60,fontWeight: FontWeight.bold),),
              Text(getFeedback(bmiResult),style: TextStyle(fontSize: 18,color: Colors.white),),

            ],
          ),

        ), ),),
    ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
        backgroundColor: AppColors.primaryColor,
        minimumSize: const Size(double.infinity, 60),
      ),
      onPressed:() {
        Navigator.pop(context);
      },
      child: const Text(
        "Recalculate",
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ],
) ,
    );
  }
}
