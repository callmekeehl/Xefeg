import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:xefag/constants/colors.dart';
import 'package:xefag/constants/icons_path.dart';
import 'package:xefag/constants/images_path.dart';
import 'package:xefag/screens/red_detail_screen.dart';
import 'package:xefag/screens/yellow_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: blueColor,
      body: Stack(
        children: [
          // background container
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(blueLogo)),
              gradient : RadialGradient(
                center: Alignment.center,
                  radius: 1.1,
                  colors: [
                    blueColor,
                    darkBlue
                  ])
            ),
          ),

          // appbar container
          Positioned(
            top: media.height * 0.07,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: media.height * 0.07,
                width: media.width,
                color: Colors.transparent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // logo an title
                    SizedBox(
                      width: media.width /2.5,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // logo image container
                          Container(
                            height: media.height * 0.07,
                            width: media.width / 6,
                            decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(whiteLogo), fit: BoxFit.cover)
                            ),
                          ),
                          // app title
                          Text("Xefag", style: TextStyle(fontFamily: "cadillac", color: Colors.white, fontSize: 28),),
                        ],
                      ),
                    ),

                    // account and cart
                    SizedBox(
                      width: media.width /2.5 ,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // profile button container
                          Container(
                            height: 45,
                            width: 45,
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                color: darkBlue,
                                shape: BoxShape.circle
                            ),
                            child: SvgPicture.asset(profile, color: Colors.white,),
                          ),
                          // cart button container
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            height: 50,
                            width: 50,
                            padding: EdgeInsets.all(6),
                            child: SvgPicture.asset(cart),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )),

          // all text container
          Positioned(
            top: media.height * 0.18,
              right: media.width * 0.1,
              left: media.width * 0.1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: media.height /2,
                width: media.width * 0.8,
                decoration: BoxDecoration(
                  color: Colors.transparent
                ),
                child: Column(
                  children: [
                    // the 2 buttons row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: darkBlue,
                            borderRadius: BorderRadius.circular(30)
                          ),
                          height: media.height * 0.05,
                          width: media.width /3,
                          child: Center(child: Text("Products", style: TextStyle(color: Colors.white, fontFamily: "secondaSoft", fontSize: 18),),),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: darkBlue,
                              borderRadius: BorderRadius.circular(30)
                          ),
                          height: media.height * 0.05,
                          width: media.width /3,
                          child: Center(child: Text("Contact", style: TextStyle(color: Colors.white, fontFamily: "secondaSoft", fontSize: 18),),),
                        ),
                      ],
                    ),
                    SizedBox(height: 50,),
                    //Liltte text
                    Text("Flexible solution", style: TextStyle(color: Colors.white, fontFamily: "seconda", fontSize: 20, fontWeight: FontWeight.bold),),
                    Text("for all kind of people", style: TextStyle(color: Colors.white, fontFamily: "seconda", fontSize: 20, fontWeight: FontWeight.bold),),

                    SizedBox(height: 20,),
                    // Bg text
                    Text("Powerful\n   Boost", style: TextStyle(fontSize: 80, fontFamily: "seconda", fontWeight: FontWeight.bold, color: Colors.white, height: 1),),

                  ],
                ),
              )),

          // red pills
          Positioned(
            bottom: media.height * 0.18,
              right: media.width * 0.09,
              child: GestureDetector(
                onTap: ()=>{
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> RedDetailScreen()))
                },
                child: Transform(
                  transform: Matrix4.rotationZ(0.2),
                  alignment: Alignment.center,
                  child: Hero(
                      tag: redMedoc,
                      child: Container(
                        height: media.height * 0.38,
                        width: media.width * 0.5,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            image: DecorationImage(image: AssetImage(redMedoc), fit: BoxFit.cover)
                        ),
                      ),)
                ),
              )
          ),

          // yellow pills
          Positioned(
              bottom: media.height * 0.14,
              left: media.width * 0.09,
              child: GestureDetector(
                onTap: ()=>{
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> YellowDetailScreen()))
                },
                child: Transform(
                  transform: Matrix4.rotationZ(-0.2),
                  alignment: Alignment.center,
                  child: Hero(
                    tag: yellowMedoc,
                      child: Container(
                        height: media.height * 0.38,
                        width: media.width * 0.4,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            image: DecorationImage(image: AssetImage(yellowMedoc), fit: BoxFit.cover)
                        ),
                      ),)
                ),
              )
          ),

          // bottom text container
          Positioned(
            bottom: media.width * 0.01,
              child: Container(
                height: media.height * 0.20,
                width: media.width,
                decoration: BoxDecoration(
                  color: Colors.transparent
                ),
                child: Column(
                  children: [
                    Text("About Xefag", style: TextStyle(color: Colors.white, fontSize: 18),),
                    SizedBox(height: 10,),
                    Text("Helping humans", style: TextStyle(color: Colors.white, fontSize: 33, fontFamily: "seconda", fontWeight: FontWeight.bold, height: 1.2),),
                    Text("become happier &", style: TextStyle(color: Colors.white, fontSize: 33, fontFamily: "seconda", fontWeight: FontWeight.bold, height: 1.2),),
                    Text("healthier!", style: TextStyle(color: Colors.white, fontSize: 33, fontFamily: "seconda", fontWeight: FontWeight.bold, height: 1.2),)

                  ],
                ),
              )
          )

        ],
      ),
    );
  }
}
