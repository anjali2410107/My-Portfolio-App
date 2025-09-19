import 'package:flutter/material.dart';
import 'package:portfolioanjali/about.dart';
import 'package:portfolioanjali/home.dart';
import 'package:portfolioanjali/intro.dart';

class MyExperience extends StatefulWidget {
  const MyExperience({super.key});

  @override
  State<MyExperience> createState() => _MyExperienceState();
}

class _MyExperienceState extends State<MyExperience> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child:
        Container(
            child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 350),
                    child:Center(
                      child:ShaderMask(
                        shaderCallback: (rect)
                        {
                          return LinearGradient(
                              begin: Alignment.center,
                              end: Alignment.bottomCenter,
                              colors: [Colors.black,Colors.transparent])
                              .createShader(Rect.fromLTRB(50, 0, rect.width, rect.height));
                        },
                        blendMode:BlendMode.dstIn,
                        child: Image.asset(
                          'assets/assetsimage.jpg',
                          height:600,
                          fit:BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.49),
                    child: Column(
                        children: [

                          Text(
                            'Anjali Agarwal',
                            style: TextStyle(color: Colors.white,fontSize: 40,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 1,
                          ),
                          Text(
                            'App Developer',
                            style: TextStyle(color: Colors.white,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'My Education:',
                            style: TextStyle(color: Colors.white,
                                fontSize: 18,fontWeight: FontWeight.bold
                            ),
                          ),


                          Container(
                            padding:EdgeInsets.all(18),
                            margin:EdgeInsets.symmetric(horizontal: 18)   ,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white24),
                            ),
                            child:  Text(
                              'I have completed my schooling from RLPS Jhansi and scored 94.8% in class 10th and 90% in class 12th.Currently I am pursuing btech from AKGEC Ghaziabad.',
                              style: TextStyle(color: Colors.white,
                                fontSize: 16,
                                height: 1.0,
                              ),
                              textAlign: TextAlign.justify,                  ),
                          ),



                          SizedBox(height: 9),
                          Text(
                            'My Work Experience:',
                            style: TextStyle(color: Colors.white,
                                fontSize: 18,fontWeight: FontWeight.bold
                            ),
                          ),
                          SizedBox(height: 5),

                          Container(
                            padding:EdgeInsets.all(12),
                            margin:EdgeInsets.symmetric(horizontal: 18)   ,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white24),
                            ),
                            child:  Text('I am working as trainee in Google Development Group and Big Data Centre Of Excellence.',
                              style: TextStyle(color: Colors.white,
                                fontSize: 16,
                                height: 1.0,
                              ),
                              textAlign: TextAlign.justify,                  ),
                          ),


                          SizedBox(height: 8,),





                          TextButton(
                            onPressed:() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => MyHome()),
                              );
                            },
                            child: Text('Next page',style: TextStyle(color: Colors.white),),
                          ),


                          TextButton(
                            onPressed:() {
                              Navigator.pop(
                                context,
                                MaterialPageRoute(builder: (context) => MyIntro()
                                ),
                              );
                            },
                            child: Text('Previous Page',style: TextStyle(color: Colors.white),),
                          ),

                        ]
                    ),
                  ),

                ]
            )
        ),
      ),

    );
  }
}
