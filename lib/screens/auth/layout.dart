import 'package:bicycle/core/constants.dart';
import 'package:bicycle/widgets/card.dart';
import 'package:bicycle/widgets/image.dart';
import 'package:flutter/material.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    // required this.child,
  });

  // final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      primary: false,
      appBar: AppBar(
        backgroundColor: ConstantColors.transparent,
      ),
      body: Padding(
        padding: ConstantPadding.padding20,
        child: SizedBox.expand(
          child: Column(
            spacing: ConstantSpacing.xl * 3,
            children: [
              AppImage(
                iconName: ConstantAssets.bike,
              ),
              AppCard(
               child: Text("Hello World"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
