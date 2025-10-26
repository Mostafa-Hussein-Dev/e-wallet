import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height,
      width: size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40),
          Image.asset(
            'assets/images/logo.png',
            width: 200,
            height: 200,
          ),
          SizedBox(height: 50),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: AppLocalizations.of(context)!.onboarding_welcome_title_line_1,
                  style: Theme.of(context).textTheme.headline3,
                ),
                TextSpan(
                  text: '\n', // Ensures a line break between the two lines
                ),
                TextSpan(
                  text: AppLocalizations.of(context)!.onboarding_welcome_title_line_2,
                  style: Theme.of(context).textTheme.headline3?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 60),
          Text(AppLocalizations.of(context)!.onboarding_welcome_swipe_message),
          SizedBox(height: 60),
        ],
      ),
    );
  }
}
