import 'package:flutter/material.dart';
import 'package:portfolioanjali/experience.dart';
import 'package:wtf_sliding_sheet/wtf_sliding_sheet.dart';class MyIntro extends StatefulWidget {
  const MyIntro({super.key});

  @override
  State<MyIntro> createState() => _MyIntroState();
}

class _MyIntroState extends State<MyIntro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: Container(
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

                        child:
                        Image.asset(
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
                          'Hello I am',
                          style: TextStyle(color: Colors.white,fontSize: 20),
                        ),
                        Text(
                          'Anjali Agarwal',
                          style: TextStyle(color: Colors.white,fontSize: 30,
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
                        SizedBox(height: 1,),
                        Text(
                          'Google Development Group',
                          style: TextStyle(color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom:80,
                    right: 10,
                    left:10,
                    child:Container(
                      padding:EdgeInsets.all(18),
                      margin:EdgeInsets.symmetric(horizontal: 15)   ,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child:  Text(
                        '  My domain is app development.My branch is CSE. I belongs to Jhansi. '
                            'Currently I am practicing flutter and I am also dedicated towards Competitive Programming.'
                            'I also wants to explore Machine Learning in future.'
                        ,
                        style: TextStyle(color: Colors.white,
                          fontSize: 16,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),

                  Positioned(
                    bottom: 30,
                    left: 0,
                    right: 0,

                    child:Center(
                      child:TextButton(
                        onPressed:() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyExperience()),
                          );
                        },
                        child: Text('Next Page',style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  )


                ]
            )
        )
    );
  }
}