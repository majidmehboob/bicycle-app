import 'package:bicycle/core/constants.dart';
import 'package:bicycle/widgets/card.dart';
import 'package:bicycle/widgets/image.dart';
import 'package:flutter/material.dart';

import '../consts/const.dart';

class AppLayout extends StatelessWidget {
  const AppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final DraggableScrollableController controller =
        DraggableScrollableController();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        scrolledUnderElevation: 0,
        backgroundColor: ConstantColors.transparent,
        title: Text("PEUGEOT - LR01"),
      ),
      body: Stack(
        children: [
          SizedBox.expand(
            child: ClipPath(
              clipper: ClipBg(),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomRight,
                      colors: [
                        CustomAppColors.color_37B6E9,
                        CustomAppColors.color_4B4CED
                      ]),
                ),
              ),
            ),
          ),
          Padding(
            padding: ConstantPadding.padding20,
            child: Column(
              children: [
                AppImage(iconName: ConstantAssets.bike2),
              ],
            ),
          ),
          DraggableScrollableSheet(
            controller: controller,
            initialChildSize: 0.15,
            minChildSize: 0.08,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return GestureDetector(
                onTap: () {
                  controller.animateTo(
                    0.4,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                decoration: BoxDecoration(
                    borderRadius: ConstantRadius.radiusOnlyTop20,
                    gradient: LinearGradient(
                        colors:[
                          ConstantColors.white.withValues(alpha: 0.2),
                          ConstantColors.black.withValues(alpha: 0.5),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomCenter,
                    )
                ),
                child: Padding(
                  padding: ConstantPadding.padding04,
                  child: Container(
                      decoration: BoxDecoration(
                          borderRadius: ConstantRadius.radiusOnlyTop20,
                          gradient: LinearGradient(
                              colors:[
                                ConstantColors.cardGradient1,
                                ConstantColors.cardGradient2,
                              ],
                              // begin: Alignment.centerRight,
                              // end: Alignment.bottomCenter,
                              stops: [0,100]
                          )
                      ),
                      child:Row(
                        children: [

                        ],
                      )
                  ),
                ),
              ),

              );
            },
          ),
        ],
      ),
    );
  }
}

class ClipBg extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(size.width, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
