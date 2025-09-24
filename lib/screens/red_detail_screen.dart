import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:xefag/constants/colors.dart';
import 'package:xefag/constants/images_path.dart';

import '../constants/icons_path.dart';

class RedDetailScreen extends StatefulWidget {
  const RedDetailScreen({super.key});

  @override
  State<RedDetailScreen> createState() => _RedDetailScreenState();
}

class _RedDetailScreenState extends State<RedDetailScreen> {
  int quantity = 0;
  double price = 0;

  void decrement(){
    setState(() {
      quantity --;
      price = price -25.50;
      if (quantity < 0){
        quantity =0;
      }
      if (price < 0){
        price = 0;
      }
    });
  }
  void increment(){
    setState(() {
      quantity ++;
      price = price + 25.50;
    });
  }
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: redColor,
      body: Stack(
        children: [
          // background container
          Container(
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(redLogo)),
                gradient : RadialGradient(
                    center: Alignment.center,
                    radius: 1.1,
                    colors: [
                      redColor,
                      crimsonColor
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
                      width: media.width /2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // back button
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle
                            ),
                            child: IconButton(
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                icon: Icon(Icons.arrow_back_ios)),
                          ),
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
                                color: crimsonColor,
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

          //right sibar number colum
          Positioned(
              top: media.height * 0.17,
              right: 0,
              child: Container(
                height: media.height / 5.5,
                width: media.width * 0.2,
                decoration: BoxDecoration(
                    color: Colors.transparent
                ),

                // numners row
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle
                      ),
                      child: Center(child: Text("30", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),),),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle
                      ),
                      child: Center(child: Text("60", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold),),),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle
                      ),
                      child: Center(child: Text("90", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 20, fontWeight: FontWeight.bold),),),
                    ),
                  ],
                ),
              )),

          // relax and sleep row
          Positioned(
              top: media.height * 0.18,
              left: media.width * 0.06,
              child: Container(
                height: media.height * 0.04,
                width: media.width / 2,
                decoration: BoxDecoration(
                    color: Colors.transparent
                ),
                child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // relax
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.grey
                              )
                          ),
                          padding: EdgeInsets.all(5),
                          child: SvgPicture.asset(flower, height: 18, width: 10, color: Colors.grey,),
                        ),
                        Text(" Relax", style: TextStyle(fontFamily: "seconda", fontWeight: FontWeight.bold, fontSize: 18, color: Colors.grey),)
                      ],
                    ),

                    // Sleep
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                              )
                          ),
                          padding: EdgeInsets.all(5),
                          child: SvgPicture.asset(moon, height: 18, width: 10, color: Colors.white,),
                        ),
                        Text(" Sleep", style: TextStyle(fontFamily: "seconda", fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),)
                      ],
                    )
                  ],
                ),
              )
          ),
          // white bottom container
          Positioned(
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                height: media.height/2.7,
                width: media.width,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(50), topRight: Radius.circular(50)),
                    color: Colors.white
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Relax 30", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40, fontFamily: "seconda"),),
                    Text("Dissolvable Wafers", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40, fontFamily: "seconda", height: 0.9),),
                    Text("250 mg", style: TextStyle(fontFamily: "seconda", fontSize: 20, color: Colors.grey, height: 3),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("\$" + price.toString(), style: TextStyle(fontFamily: "seconda", fontSize: 38, fontWeight: FontWeight.bold),),
                        SizedBox(
                          width: media.width /2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              // remove button
                              GestureDetector(
                                onTap: decrement,
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle
                                  ),
                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: yellowColor
                                        )
                                    ),
                                    child: Icon(Icons.remove, color: Colors.yellow,),
                                  ),
                                ),
                              ),
                              // quantity text
                              Text(quantity.toString(), style: TextStyle(fontFamily: "seconda", fontWeight: FontWeight.bold, fontSize: 30, ),),
                              // add button
                              GestureDetector(
                                onTap: increment,
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle
                                  ),
                                  child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: yellowColor
                                        )
                                    ),
                                    child: Icon(Icons.add, color: Colors.yellow,),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),

                    SizedBox(height: 30,),
                    // buy button
                    ElevatedButton(
                        onPressed: (){},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: yellowColor,
                          padding: EdgeInsets.all(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.credit_card_rounded, size: 30, color: Colors.black,),
                            Text("  Buy Now", style: TextStyle(fontFamily: "seconda", fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),)
                          ],
                        ))
                  ],
                ),
              )
          ),

          // center image container
          Positioned(
              top: media.height / 4.5,
              left: media.width * 0.23,
              child: Hero(tag: redMedoc,
                  child: Container(
                    height: media.height * 0.4,
                    width: media.width/1.8,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        image: DecorationImage(image: AssetImage(redMedoc), fit: BoxFit.cover)
                    ),
                  )
              )
          )
        ],
      ),
    );
  }
}
