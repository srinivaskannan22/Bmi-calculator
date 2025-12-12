import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'smallwidget.dart';
import 'constant.dart';
import 'result.dart';
void main() {
  runApp(myapp2());
}


class myapp2 extends StatelessWidget {
  const myapp2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primaryColor: Colors.red,
          brightness: Brightness.dark,
        ),
        // home: MyApp(),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyApp(),
        '/result': (context) => Resultpage(height: sliderheight,weight: weight_person,),
      },
    );
  }
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

enum Gender{
  male,
  female
}



class _MyAppState extends State<MyApp> {
  Gender? selectedGender;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child:GestureDetector(
                onTap: () {
                  setState(() {
                    selectedGender=Gender.male;

                  });
                },

                child: SmallWidget(
                  color:selectedGender==Gender.male?activeColor:inactiveColor,
                  cardChild: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(FontAwesomeIcons.mars, size: 90),
                      SizedBox(height: 10),
                      Text(
                        'Male',
                        textAlign: TextAlign.center,
                        style: styling,
                      ),
                    ],
                  ),
                ),
              ), ),
              Expanded(child:
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedGender=Gender.female;

                  });
                },
                child: SmallWidget(
                  color:selectedGender==Gender.female?activeColor:inactiveColor,
                  cardChild: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(FontAwesomeIcons.venus, size: 90),
                      SizedBox(height: 10),
                      Text(
                          'Female',
                          textAlign: TextAlign.center,
                          style: styling
                      ),
                    ],
                  ),
                ),
              ),)



            ],
          ),
          Expanded(child: SmallWidget(color: inactiveColor,

              cardChild:Column(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Height',
                      style: styling
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(sliderheight.toString(),
                        style: numberstyle,),
                      Text('cm',
                          style: styling)
                    ],
                  ),
                  Slider(value: sliderheight.toDouble(),
                      min: 120.0,
                      max: 220.0,
                      activeColor: Colors.red,
                      inactiveColor: Colors.yellow,
                      onChanged:(double newValue){
                        setState(() {
                          sliderheight=newValue.round();
                        });
                      } )
                ],
              )),),
          Row(
            children: [
              Expanded(child: SmallWidget(color: inactiveColor,
                  cardChild: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Weight",style: styling),
                      Text(weight_person.toString(),style: numberstyle),
                      Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing:10,
                        children: [
                          RoundIcon(icon: FontAwesomeIcons.minus,onPressed: () {
                            setState(() {
                              weight_person--;
                            });
                          },),
                          RoundIcon(icon: FontAwesomeIcons.plus,onPressed: () {
                            setState(() {
                              weight_person++;
                            });
                          },)
                        ],
                      ),

                    ],
                  )),),

              Expanded(child:
              SmallWidget(color: inactiveColor,cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text('Age',style: styling,),
                  Text(age.toString(),style:numberstyle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      RoundIcon(icon: FontAwesomeIcons.minus,onPressed: () {
                        setState(() {
                          age--;
                        });
                      },),
                      RoundIcon(icon: FontAwesomeIcons.plus,onPressed: () {
                        setState(() {
                          age++;
                        });
                      },)

                    ],
                  )
                ],
              )
              ),)
            ],
          ),
          GestureDetector(
            onTap: (){
              Navigator.pushNamed(context, '/result',arguments: {'height': sliderheight,
                'weight': weight_person,});
              // Navigator.push(context, MaterialPageRoute(builder: (context)=>Resultpage()));
            },

            child: Container(
              height: 40,
              child:Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Calculate',style: TextStyle(fontWeight: FontWeight.bold,fontSize:30),)
                ],
              ),
              decoration: BoxDecoration(
                color: bottomContainerColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}





class RoundIcon extends StatelessWidget {
  const RoundIcon({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      child: Icon(icon),
      onPressed: onPressed,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      fillColor: Colors.red,
      constraints: const BoxConstraints.tightFor(
        width: 56,
        height: 56,
      ),
    );
  }
}






