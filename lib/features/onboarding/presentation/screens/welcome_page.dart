import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kultor/app/router/app_routes.dart';
import 'package:kultor/app/theme/app_colors.dart';
import 'package:kultor/app/theme/app_dimensions.dart';
import 'package:kultor/app/theme/app_text_styles.dart';
import 'package:kultor/core/constants/app_assets.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.welcome, fit: BoxFit.cover),
          Container(color: Colors.black.withValues(alpha: 0.5)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  const Spacer(flex: 5),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppAssets.logo,
                          width: 130,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(
                                text: 'KUL',
                                style: TextStyle(color: AppColors.primaryPink),
                              ),
                              TextSpan(text: 'TOR'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 2),
                  Text('Le cinéma sans limite.', style: AppTextStyles.body),
                  const SizedBox(height: AppSpacing.sm),
                  Text('Films, séries et bien plus.'),
                  const SizedBox(height: AppSpacing.lg),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: () => context.go(AppRoutes.home),
                      child: const Text('Commencer'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
