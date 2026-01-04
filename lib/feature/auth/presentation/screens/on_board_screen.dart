import 'package:flutter/material.dart';
import 'package:online_store/core/widget/custom_button.dart';
import 'package:online_store/feature/auth/presentation/screens/signup.dart';

import '../../../../core/app_images.dart';
import '../../../../core/theme/app_style.dart';

class OnBoardScreen extends StatelessWidget {
  const OnBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.onBoardBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(AppImages.whiteLogo),
            Text(
              "    Welcome \n to our store",
              style: AppStyles.headlineLarge.copyWith(
                color: Colors.white,
                fontSize: 40,
              ),
            ),
            Text(
              "Ger your groceries in as fast as one hour",
              style: AppStyles.bodyMedium.copyWith(color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
              child: CustomButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => SignUp()),
                  );
                },
                text: "Get Started",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
