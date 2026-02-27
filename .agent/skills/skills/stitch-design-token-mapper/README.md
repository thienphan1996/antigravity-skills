# stitch_design_token_mapper

A specialized utility for bridging design data from Google Stitch to Flutter's theme system using abstract design tokens.

## Overview

The `stitch_design_token_mapper` skill is the second step in the design-to-production pipeline. After `stitch_ui_parser` has normalized the structure, this skill focuses purely on the **styling layer**. It replaces raw visual attributes with semantic references that match your project's `AppTheme`, `AppSpacing`, and `AppTypography` structures.

## Key Benefits

- **Design System Consistency**: Guarantees that every generated UI element uses your existing project tokens.
- **Maintainability**: Changing a theme color in `AppTheme` will automatically reflect in any UI generated through this pipeline.
- **Zero Hardcoding**: Eliminates the risk of "magic numbers" or random hex codes entering your Flutter code.

## How to Use

Provide this skill with a normalized UI tree (or ask it to work on the output of a previous step) and specify your project's design system conventions.

**Example Prompt:**
> "Apply our design tokens to this normalized tree. Colors should map to `ColorRes`, spacing to `AppSpacing`, and text styles to `AppTypography`."

## Token Mapping Rules

| Category | Source (Stitch Ref) | Target (Flutter Token) |
| :--- | :--- | :--- |
| **Colors** | `color.secondary` | `AppTheme.colors.secondary` |
| **Spacing** | `spacing.lg` | `AppSpacing.lg` |
| **Type** | `font.body` | `AppTypography.body` |
| **Radius** | `radius.rounded` | `AppRadius.large` |

## Validation

The skill performs a "Strict Mode" check before completion to ensure:
1. No `Color(0xFF...)` strings exist.
2. No literal `fontSize` or `letterSpacing` values are present.
3. Every style property points to a valid project token.
