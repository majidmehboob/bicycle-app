import 'dart:ui';

import 'package:bicycle/consts/const.dart';
import 'package:flutter/material.dart';

class ScaffordSecond extends StatefulWidget {
  const ScaffordSecond({super.key});

  @override
  State<ScaffordSecond> createState() => _ScaffordSecondState();
}

class _ScaffordSecondState extends State<ScaffordSecond> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: CustomAppColors.color_242C3B,
            ),
          ),
        ClipPath(
          clipper: BackgroundClipContainer(),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    CustomAppColors.color_37B6E9,
                    CustomAppColors.color_4B4CED
                  ]),
            ),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(

            backgroundColor: Colors.transparent,
            leading: Padding(padding: EdgeInsets.symmetric(horizontal: 26,vertical: 10),
              child: Text("Choose Your Bike",style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,

                fontFamily: 'poppins'
              ),),
            ),
            leadingWidth: MediaQuery.sizeOf(context).width * 0.6,
            actions:[
              Container(
                width: 44.0,
                height: 44.0,
                margin: EdgeInsets.symmetric(horizontal: 26,vertical: 0),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          CustomAppColors.color_34C8E8,
                          CustomAppColors.color_4E4AF2
                        ])
                ),
                child: Center(
                  child: ImageIcon(AssetImage("assets/icons/search.png"),color: Colors.white,),
                ),
              )
            ],

          ),
          body: Padding(padding: EdgeInsets.all(20.0),
            child: Column(
              children: [


                // ClipRRect(
                //   borderRadius: BorderRadius.circular(20),
                //
                //   child:
                  ClipPath(
                    // transform: Matrix4.skewY(0.3),
                    clipper: CustomClipContainer(),
                  child:BackdropFilter(filter: ImageFilter.blur(sigmaY: 100,sigmaX: 100),
                    child: Container(
                      width: double.infinity,
                      height: 240,
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 20),
                      decoration: BoxDecoration(


                          gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                CustomAppColors.color_353F54,
                                CustomAppColors.color_222834
                              ]),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0x803B475F), // 50% opacity
                              offset: const Offset(0, -20),
                              blurRadius: 60,
                            ),
                            BoxShadow(
                              color: const Color(0x9910141C), // 60% opacity
                              offset: const Offset(0, 20),
                              blurRadius: 60,
                            ),
                          ]
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/bike_1.png"),
                          SizedBox(height: 6,),
                          Text("30% Off",style: TextStyle(color: Colors.white,fontSize: 26,fontWeight: FontWeight.bold),)
                        ],
                      ),
                      // child: Container(
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(20),
                      //     border: Border.all(
                      //       width: 2,
                      //       style: BorderStyle.solid,
                      //       color: Colors.transparent,
                      //     ),
                      //     gradient: const LinearGradient(
                      //       begin: Alignment.topRight,
                      //       end: Alignment.bottomLeft,
                      //       colors: [
                      //         Color(0x33FFFFFF), // 20% white
                      //         Color(0xFF000000), // black
                      //         Color(0xFF000000), // black
                      //       ],
                      //       stops: [0.0, 0.84, 1.0], // matches Figma stops
                      //     ),
                      //   ),
                      // ),
                    ),),
                  ),

                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    myBoxContainer(Center(child: Text("All",style: TextStyle(color: Colors.white),),),20),
                    myBoxContainer(ImageIcon(AssetImage("assets/icons/battery.png"),size: 26,color: Colors.white,),10),
                    myBoxContainer(ImageIcon(AssetImage("assets/icons/road.png"),size: 26,color: Colors.white,),0),
                    myBoxContainer(ImageIcon(AssetImage("assets/icons/mountain.png"),size: 26,color: Colors.white,),-10),
                    myBoxContainer(ImageIcon(AssetImage("assets/icons/helmet.png"),size: 26,color: Colors.white,),-20),
                  ],
                ),
                Container(
                  width:200,
                  height: 300,
                  // clipper: CustomGridClipContainer(),
                  child: Transform(

                    transform: Matrix4.skewY(-0.15 ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              CustomAppColors.color_363E51,
                              CustomAppColors.color_191E26
                            ]),
                      ),
                    ),
                  ),
                ),
// SizedBox(height: 80,),
//        Expanded(child:   GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//          mainAxisSpacing: 10.0,
//          crossAxisSpacing: 10.0,
//          crossAxisCount:2,
//          childAspectRatio: 0.7
//        ),
//          children: [
//            Container(
//              width:300,
//              height: 800,
//              // clipper: CustomGridClipContainer(),
//              child: Transform(
//
//                transform: Matrix4.skewY(-0.3),
//                child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   gradient: LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [
//                       CustomAppColors.color_363E51,
//                         CustomAppColors.color_191E26
//                       ]),
//                 ),
//                ),
//              ),
//            ),
//            Container(
//              decoration: BoxDecoration(
// borderRadius: BorderRadius.circular(20),
//                gradient: LinearGradient(
//                    begin: Alignment.topLeft,
//                    end: Alignment.bottomRight,
//                    colors: [
//                      CustomAppColors.color_363E51,
//                      CustomAppColors.color_191E26
//                    ]),
//              ),
//            ),
//
//          ],
//        ))



              ],
            ),
          ),
          bottomNavigationBar:
          ClipPath(

         child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    CustomAppColors.color_353F54,
                    CustomAppColors.color_222834
                  ]),
            ),
            child:
            BottomNavigationBar(
                backgroundColor:CustomAppColors.color_191E26,
                type:BottomNavigationBarType.fixed,
              unselectedIconTheme: IconThemeData(
                color:Colors.black26
              ),

                elevation: 0,
              fixedColor: Colors.blue,
              showSelectedLabels: false,
                showUnselectedLabels: false,
                items: [
              BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/bicycle.png")),label:''),
              BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/map.png")),label:''),
              BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/cart.png")),label:''),
              BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/person.png")),label:''),
              BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/doc.png")),label:''),
            ]),
    ),),
          ),

      ] );
    //   ],
    // );

  }
  Widget myBoxContainer(Widget child,double posY){
    return Transform.translate(offset: Offset(0,posY),
       child:  Container(
          width: 50,
          height: 50,
          padding: EdgeInsets.all(10.0),
          margin: EdgeInsets.symmetric(horizontal:4,vertical: 4),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    CustomAppColors.color_353F54,
                    CustomAppColors.color_222834
                  ]),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x803B475F), // 50% opacity
                  offset: const Offset(0, -20),
                  blurRadius: 60,
                ),
                BoxShadow(
                  color: const Color(0x9910141C), // 60% opacity
                  offset: const Offset(0, 20),
                  blurRadius: 60,
                ),
              ]

          ),
          child:child ,
        ));
  }
}

class CustomClipContainer extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    const radius = 20.0;
    final path = Path();

    // Start slightly down for top-left curve
    path.moveTo(0, radius);

    // 🔵 Top-left corner
    path.arcToPoint(
      const Offset(20, 0),
      radius: const Radius.circular(radius),
      clockwise: true,
    );

    // ➡️ Top edge
    path.lineTo(size.width - radius, 0);

    // 🔵 Top-right corner
    path.arcToPoint(
      Offset(size.width, radius),
      radius: const Radius.circular(radius),
      clockwise: true,
    );

    // ⬇️ Right edge (before cut)
    path.lineTo(size.width, size.height - 40 - radius);

    // 🔵 Corner before slope (right side)
    path.arcToPoint(
      Offset(size.width - radius, size.height - 40),
      radius: const Radius.circular(radius),
      clockwise: true,
    );

    // 🔻 Diagonal cut (smooth start)
    path.lineTo(radius, size.height);

    // 🔵 Bottom-left corner
    path.arcToPoint(
      Offset(0, size.height - radius),
      radius: const Radius.circular(radius),
      clockwise: true,
    );

    // ⬆️ Left edge
    path.lineTo(0, radius);

    path.close();
    return path;
   // Path path =Path();
   // path.lineTo(0, size.height);
   // path.lineTo(size.width,size.height-45);
   // path.lineTo(size.width,0);
   // path.close();
   // return path;
   //  final path = Path();
   //  const radius = 20.0;
   //
   //  // Start from top-left with radius
   //  path.moveTo(0, radius);
   //
   //  // Top-left corner
   //  path.quadraticBezierTo(0, 0, radius, 0);
   //
   //  // Top edge → top-right
   //  path.lineTo(size.width - radius, 0);
   //
   //  // Top-right corner
   //  path.quadraticBezierTo(size.width, 0, size.width, radius);
   //
   //  // Right edge
   //  path.lineTo(size.width, size.height - 45 - radius);
   //
   //  // Bottom-right slanted corner (rounded)
   //  path.quadraticBezierTo(
   //    size.width,
   //    size.height - 45,
   //    size.width - radius,
   //    size.height - 45 + radius,
   //  );
   //
   //  // Bottom slanted line
   //  path.lineTo(radius, size.height);
   //
   //  // Bottom-left corner
   //  path.quadraticBezierTo(0, size.height, 0, size.height - radius);
   //
   //  path.close();
   //  return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper){
    return false;
  }
}
class CustomGridClipContainer extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path =Path();
    path.moveTo(0, size.height-10);
    path.lineTo(320, 180);
    path.lineTo(size.width,250);
    path.lineTo(size.width,size.height);

    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper){
    return false;
  }
}
class BackgroundClipContainer extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path =Path();
    path.moveTo(0, size.height);
    path.lineTo(320, 180);
    path.lineTo(size.width,250);
    path.lineTo(size.width,size.height);

    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper){
    return false;
  }
}