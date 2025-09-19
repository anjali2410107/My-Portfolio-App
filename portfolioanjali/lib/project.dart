import 'package:flutter/material.dart';
import 'package:portfolioanjali/about.dart';
import 'package:portfolioanjali/experience.dart';

class MyProject extends StatefulWidget {
  const MyProject({super.key});

  @override
  State<MyProject> createState() => _MyProjectState();
}

class _MyProjectState extends State<MyProject> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar:AppBar(
          backgroundColor: Color(0xff252525),
          title: Text('Projects', style: TextStyle(color: Colors.white,),
          )
      ),
      body: SingleChildScrollView(
        child:Container(
          alignment:Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 220,
                width: MediaQuery.of(context).size.width*0.9,
                child: Card(
                  color: Color(0xff262628),
                  child:Container(
                    child:Column(
                      children: [
                        Text('FLUTTER',style: TextStyle(
                            color: Colors.white,fontSize: 20
                        ),),
                        SizedBox(height: 10),
                        Text('Portfolio App',style: TextStyle(
                            color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold
                        ),),
                        SizedBox(height: 10),

                        Text('Include introduction,skills,education,experience,contact details',style: TextStyle(
                            color: Colors.white,fontSize: 18
                        ),)

                      ],
                    ),
                  ),
                ),
              ),
              Container(
                height: 220,
                width: MediaQuery.of(context).size.width*0.9,
                child: Card(
                  color: Color(0xff262628),
                  child:Container(
                    child:Column(
                      children: [
                        Text('Html/Css',style: TextStyle(
                            color: Colors.white,fontSize: 20
                        ),),
                        SizedBox(height: 10),
                        Text('Quiz App',style: TextStyle(
                            color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold
                        ),),
                        SizedBox(height: 10),

                        Text('Quiz based on Animals ',style: TextStyle(
                            color: Colors.white,fontSize: 18
                        ),)

                      ],
                    ),
                  ),
                ),
              ),
              Container(
                height: 220,
                width: MediaQuery.of(context).size.width*0.9,
                child: Card(
                  color: Color(0xff262628),
                  child:Container(
                    child:Column(
                      children: [
                        Text('JAVA',style: TextStyle(
                            color: Colors.white,fontSize: 20
                        ),),
                        SizedBox(height: 10),
                        Text('Stone Paper Scissor',style: TextStyle(
                            color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold
                        ),),
                        SizedBox(height: 10),

                        Text('A gaming app',style: TextStyle(
                            color: Colors.white,fontSize: 18
                        ),)

                      ],
                    ),
                  ),
                ),
              ),
              Container(
                height: 220,
                width: MediaQuery.of(context).size.width*0.9,
                child: Card(
                  color: Color(0xff262628),
                  child:Container(
                    child:Column(
                      children: [
                        Text('JAVA',style: TextStyle(
                            color: Colors.white,fontSize: 20
                        ),),
                        SizedBox(height: 10),
                        Text('Guess the number',style: TextStyle(
                            color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold
                        ),),
                        SizedBox(height: 10),

                        Text('A gaming app',style: TextStyle(
                            color: Colors.white,fontSize: 18
                        ),)

                      ],
                    ),
                  ),
                ),
              ),
              TextButton(
                onPressed:() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyAbout()),
                  );
                },
                child: Text('Next Page',style: TextStyle(color: Colors.white),),
              ),



              TextButton(
                onPressed:() {
                  Navigator.pop(
                    context,
                    MaterialPageRoute(builder: (context) => MyAbout()),
                  );
                },
                child: Text('Previous Page',style: TextStyle(color: Colors.white),),
              ),




            ],
          ),
        ) ,
      ),
    ) ;

  }
}