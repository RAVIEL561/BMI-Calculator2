import 'package:app2/Calculator/Page/result_page.dart';
import 'package:app2/Calculator/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:app2/core/colors.dart';
class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}
class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  double heightValue =180;
  bool ismale =true;
  int weight=60;
  int age=20;
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          title: Text("Bmi Calcilator",style: TextStyle(
            color: Colors.white,fontSize: 28,
            fontWeight: FontWeight.bold,
          ),),
          centerTitle: true,
        ),
        body: Column(
          spacing: 20,
          children: [
            Expanded(
                child:Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child:
                        InkWell(
                          onTap: (){
                            setState(() {
                              ismale=true;
                            });
                          },
                          child: Container(
                            decoration:BoxDecoration(
                              color: ismale==true ? AppColors.primaryColor :AppColors.secondaryColor,
                              borderRadius: BorderRadius.circular(20),
                            ) ,
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.male,size: 100,color: Colors.white,),
                                Text("male",style: TextStyle(color: Colors.white,fontSize: 18),),
                              ],
                            ),
                          ),
                        ),
                    ),
                    Expanded(
                     child: InkWell(
                       onTap: (){
                         setState(() {
                           ismale=false;
                         });
                       },
                       child: Container(
                       decoration: BoxDecoration(
                         color: ismale!=true ?AppColors.primaryColor :AppColors.secondaryColor,
                         borderRadius: BorderRadius.circular(20),

    ),
    width: double.infinity,
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Icon(Icons.female,size: 100,color: Colors.white,),

    Text("female",style: TextStyle(color: Colors.white,fontSize: 18),),
    ],
    ), ),
                     ),
                    ),
                  ],
                )),
            Expanded(child:
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.secondaryColor,borderRadius: BorderRadius.circular(16)),
              child:Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text("Height",style: TextStyle(fontSize: 18,color: Colors.white),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                    Text("${heightValue.round()}",style: TextStyle(color: Colors.white,fontSize: 50,fontWeight: FontWeight.bold),),
                      Text("cm",style: TextStyle(fontSize: 18,color: Colors.white),),
                    ],),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.primaryColor,
                      inactiveTrackColor: Colors.grey.shade800,
                      thumbColor: AppColors.primaryColor,
                      overlayColor: AppColors.primaryColor.withAlpha(50),
                    ),
                    child: Slider(
                      value: heightValue,
                      min: 100,
                      max: 220,
                      onChanged: (newValue) {
                        setState(() {
                          heightValue = newValue;
                        });
                      },
                    ),
                  ),
                ],
              ) ,
            )),
            Expanded(

                child:Row(
                  spacing: 16,
                  children: [
                    Expanded(child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: AppColors.secondaryColor,borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("weight",style: TextStyle(color: Colors.white,fontSize: 18),),
                          Text("$weight",style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold,color: Colors.white),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton.filled(onPressed: (){
                                setState(() {
                                  weight--;
                                });
                              }, icon: Icon(Icons.remove)),
                              IconButton.filled(onPressed: (){
                                setState(() {
                                  weight++;

                                });
                              }, icon: Icon(Icons.add)),

                            ],
                          )
                        ],
                      ),
                    ),),
                    Expanded(child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: AppColors.secondaryColor,borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("age",style: TextStyle(color: Colors.white,fontSize: 18),),
                          Text("$age",style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold,color: Colors.white),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton.filled(onPressed: (){setState(() {
                                age--;

                              });
                              }, icon: Icon(Icons.remove)),
                              IconButton.filled(onPressed: (){
                                setState(() {
                                  age++;
                                });
                              }, icon: Icon(Icons.add)),
                            ],
                          )
                        ],
                      ), ),),
                  ],
                ),
            ),
             MainButton(
              onPressed: (){
                double heightInMeter=heightValue/100;
                double bmiResult=weight/(heightInMeter*heightInMeter);
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultPage(bmiResult: bmiResult,)),);
              },
            ),
          ],
        ),
      );
  }
}
