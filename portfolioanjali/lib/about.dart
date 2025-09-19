import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
class MyAbout extends StatefulWidget
{
  const MyAbout({super.key});

  @override
  State<MyAbout> createState() => _MyAboutState();
}

class _MyAboutState extends State<MyAbout> {
  void _launchURL(String url) async
  {
    final Uri uri =Uri.parse(url);
    if(await canLaunchUrl(uri))
    {
      await launchUrl(uri,
        mode: LaunchMode.externalApplication,
      );
    }
    else
    {
      throw 'Could not launch $url';
    }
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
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
                              height:400,
                              fit:BoxFit.contain,
                            ),
                          ),
                        )
                    ),
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.53),
                      child: Column(
                        children: [
                          SizedBox(height: 5,),
                          Text(
                            'Anjali Agarwal',
                            style: TextStyle(color: Colors.white,fontSize: 40,
                                fontWeight: FontWeight.bold),
                          ),

                          SizedBox(height: 5,),
                          Text(
                            'App Developer',
                            style: TextStyle(color: Colors.white,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 60),
                          Text(
                            'Contact Info:',
                            style: TextStyle(color: Colors.white,
                                fontSize: 30,fontWeight: FontWeight.bold
                            ),
                          ),
                          SizedBox(height: 20),

                          Row(
                            mainAxisAlignment:MainAxisAlignment.center ,
                            children: [
                              IconButton(
                                icon: const FaIcon(FontAwesomeIcons.instagram,size: 40,
                                    color: Colors.white),
                                onPressed: (){
                                  _launchURL('https://www.instagram.com/anjalii.agarwal_/');
                                },
                                tooltip: 'Instagram',
                              ),
                              SizedBox(width: 20,),
                              IconButton(
                                icon: const FaIcon(FontAwesomeIcons.github,color: Colors.white,size: 40,),
                                onPressed: (){

                                  _launchURL('https://github.com/anjali2410107');
                                },

                                tooltip: 'Github',

                              ),
                              SizedBox(width: 20,),

                              IconButton(
                                  icon: const FaIcon(FontAwesomeIcons.linkedin,color: Colors.white,size: 40,),
                                  onPressed: (){
                                    _launchURL('https://www.linkedin.com/in/anjali-agarwal-047515364/');
                                  },
                                  tooltip: 'LinkedIn'
                              ),






                            ],

                          ),
                          SizedBox(height: 10,),
                        ],
                      ),
                    ),

                  ],
                ),


              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child:TextButton(
                  onPressed:() {
                    Navigator.pop(context);},
                  child: Text('Previous Page',style: TextStyle(color: Colors.white),
                  ),
                ),
              ),


            ]



        ),
      ),
    );
  }
}