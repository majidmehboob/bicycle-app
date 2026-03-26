import 'dart:ui';

import 'package:bicycle/core/constants.dart';
import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
  });
 final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
     height: 400,
     decoration: BoxDecoration(
       borderRadius: ConstantRadius.radius20,
       gradient: LinearGradient(
           colors:[
              ConstantColors.white.withValues(alpha: 0.2),
              ConstantColors.black.withValues(alpha: 0.2),
              ConstantColors.black.withValues(alpha: 0.2),
           ],
           begin: Alignment.topLeft,
           end: Alignment.centerRight,
         stops: [0,84,100]
       )
     ),
      child: Padding(
        padding: ConstantPadding.padding04,
        child: ClipRRect(
          borderRadius: ConstantRadius.radius20,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
            child: Container(
                decoration: BoxDecoration(
                    borderRadius: ConstantRadius.radius20,
                    gradient: LinearGradient(
                        colors:[
                          ConstantColors.cardGradient1.withOpacity(0.6),
                          ConstantColors.cardGradient2.withOpacity(0.6),
                        ],
                        // begin: Alignment.centerRight,
                        // end: Alignment.bottomCenter,
                        stops: [0,100]
                    )
                ),
                child: child),
          ),
        ),
      ),
    );
    // return Container(
    //   width: double.infinity,
    //   height: 400,
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(20),
    //
    //     // 🔵 Background Gradient (Fill)
    //     gradient: LinearGradient(
    //       begin: Alignment.center,
    //       end: Alignment.bottomCenter, // [0,100]
    //       colors: [
    //         const Color(0xFF353F54).withOpacity(0.6), // 60%
    //         const Color(0xFF222834).withOpacity(1.0),
    //       ],
    //     ),
    //
    //     // 🔲 Border (Stroke)
    //     border: Border.all(
    //       width: 2, // ⚠️ Flutter doesn't support 20px inside stroke exactly
    //       color: Colors.transparent,
    //     ),
    //
    //     // 🌫️ Shadow
    //     boxShadow: [
    //       BoxShadow(
    //         color: const Color(0xFF10141C).withOpacity(0.6),
    //         offset: const Offset(0, 20),
    //         blurRadius: 60,
    //       ),
    //     ],
    //   ),
    //
    //   child: ClipRRect(
    //     borderRadius: BorderRadius.circular(20),
    //
    //     // 🌫️ Background Blur
    //     child: BackdropFilter(
    //       filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
    //       child: Container(
    //         decoration: BoxDecoration(
    //           borderRadius: BorderRadius.circular(20),
    //
    //           // // 🔥 Gradient Border Simulation
    //           // border: Border.all(
    //           //   width: 1.5,
    //           //   color: Colors.white.withOpacity(0.2),
    //           // ),
    //         ),
    //         child: Text("Hello"),
    //       ),
    //     ),
    //   ),
    // );
  }
}
