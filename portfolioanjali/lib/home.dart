import 'package:flutter/material.dart';
import 'package:portfolioanjali/experience.dart';
import 'package:portfolioanjali/project.dart';
import 'package:wtf_sliding_sheet/wtf_sliding_sheet.dart';
class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State <MyHome> createState() =>  _MyHomeState();
}

class  _MyHomeState extends State <MyHome> {
  myAchiev(num, type) {
    return
      Row(
        children: [
          Text(num, style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold
          )),
          Container(
            margin: EdgeInsets.only(top: 10),
            child: Text(type),
          )

        ],
      );
  }

  mySpec(icon, tech) {
    return Container(
      width: 105,
      height: 115,
      child: Card(
          margin: EdgeInsets.all(0),
          color: Color(0xff252525),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)
          ),
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
              [
                Icon(
                  icon,
                  color: Colors.white,
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  tech,
                  style: TextStyle
                    (
                      color: Colors.white, fontSize: 16),
                )
              ],
            ),
          )
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SlidingSheet(
        elevation: 8,
        cornerRadius: 16,
        snapSpec: const SnapSpec(
          // Enable snapping. This is true by default.
          snap: true,
          // Set custom snapping points.
          snappings: [0.38, 0.7, 1.0],
          // Define to what the snappings relate to. In this case,
          // the total available space that the sheet can expand to.
          positioning: SnapPositioning.relativeToAvailableSpace,
        ),
        // The body widget will be displayed under the SlidingSheet
        // and a parallax effect can be applied to it.
        body: Container(
            child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 55),
                    child: ShaderMask(
                      shaderCallback: (rect) {
                        return LinearGradient(
                            begin: Alignment.center,
                            end: Alignment.bottomCenter,
                            colors: [Colors.black, Colors.transparent])
                            .createShader(
                            Rect.fromLTRB(50, 0, rect.width, rect.height));
                      },
                      blendMode: BlendMode.dstIn,
                      child: Image.asset(
                        'assets/assetsimage.jpg',
                        height: 400,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: MediaQuery
                        .of(context)
                        .size
                        .height * 0.49),
                    child: Column(
                      children: [
                        Text(
                          'Anjali Agarwal',
                          style: TextStyle(color: Colors.white, fontSize: 40,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        Text(
                          'App Developer',
                          style: TextStyle(color: Colors.white,
                            fontSize: 20,
                          ),),
                      ],
                    ),
                  ),
                ]
            )
        ),
        builder: (context, state) {
          // This is the content of the sheet that will get
          // scrolled, if the content is bigger than the available
          // height of the sheet.
          return Container(
            margin: EdgeInsets.only(left: 20, right: 20, top: 30,),
            height: 500,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    myAchiev('4', 'Projects'),
                    myAchiev('1', 'Society'),
                    myAchiev('1', 'club'),

                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  'Worked on',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 10,
                ),

                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        mySpec(Icons.android, 'JAVA'),
                        mySpec(Icons.android, 'C'),
                        mySpec(Icons.android, 'FLUTTER')
                      ],

                    ),


                  ],
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyProject()),
                    );
                  },
                  child: Text(
                    'Next Page', style: TextStyle(color: Colors.black),),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      MaterialPageRoute(builder: (context) => MyExperience()),
                    );
                  },
                  child: Text(
                    'Previous Page', style: TextStyle(color: Colors.black),),
                ),


              ],
            ),

          );
        },
      ),
    );
  }
}