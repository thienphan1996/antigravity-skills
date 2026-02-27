import 'package:flutter/material.dart';
import 'package:rice_calculator_premium/res/theme.dart'; // Assume typical project paths

/// A generated screen for the profile feature.
///
/// This code was generated via the flutter_ui_generator skill from
/// a normalized and token-mapped UI tree.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.colors.surface,
      body: const SingleChildScrollView(
        padding: AppSpacing.lg,
        child: Column(
          children: [
            ProfileHeaderWidget(),
            AppSpacing.verticalMd,
            ProfileInfoSectionWidget(),
            AppSpacing.verticalLg,
            ProfileActionButton(),
          ],
        ),
      ),
    );
  }
}

/// Extracted reusable header widget.
class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: AppRadius.avatar,
          backgroundColor: AppTheme.colors.primaryContainer,
          // Image would be passed via params in a real scenario
        ),
        AppSpacing.verticalSm,
        Text('John Doe', style: AppTypography.h1.copyWith(color: AppTheme.colors.onSurface)),
      ],
    );
  }
}

/// A primary action button following the design system.
class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.colors.primary,
          foregroundColor: AppTheme.colors.onPrimary,
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.md),
        ),
        onPressed: () {
          // Navigational intent or callback
        },
        child: const Text('Edit Profile'),
      ),
    );
  }
}
