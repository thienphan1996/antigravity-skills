---
name: stitch-design-token-mapper
description: "Maps design data from Google Stitch into a project-specific Flutter design system. This skill ensures that all UI styling follows the project's theme conventions by replacing raw values (hex colors, pixel sizes, etc.) with theme-safe token references like AppTheme.colors.primary or AppSpacing.md. It prevents hardcoded styling and ensures a production-safe, maintainable UI architecture."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [design-system, flutter, tokens, stitch-mcp, theming]
risk: safe
---

# stitch_design_token_mapper

## Purpose

Convert Stitch design tokens into Flutter theme-safe references. 

This skill ensures all UI styling follows the project's design system and prevents hardcoded styling values from entering the codebase.

The output must be token-aware, reusable, and Flutter production safe.

## When to Use This Skill

Use this skill when:
- You have a normalized UI tree (from `stitch_ui_parser`) and want to apply your Flutter design system to it.
- You need to ensure that colors, spacing, and typography comply with `AppTheme` or similar conventions.
- You want to eliminate hardcoded `Color(0xFF...)` or `EdgeInsets.all(...)` values.

## Input

- **Normalized UI tree**: The output from `stitch_ui_parser`.
- **Design token definitions**: (Optional) JSON or local file defining the mapping.
- **Project theme**: (Detected/Provided) Your app's current theme constants (e.g., `AppTheme.colors`, `AppTypography`).

## Core Rules

1.  **NEVER** output raw values.
    - No `Color(0xFF123456)`
    - No `EdgeInsets.all(16)`
    - No `TextStyle(fontSize: 18)`
2.  **MANDATORY Mapping**: 
    - Map to `AppTheme.colors.*`
    - Map to `AppSpacing.*`
    - Map to `AppTypography.*`
    - Map to `AppRadius.*`
    - Map to `AppShadow.*`
3.  **Strict Enforcement**: If inline styling or repeated raw values are detected, they must be auto-replaced with token mappings or proposed new tokens.

## Token Mapping Logic

### Colors
Map `token.color.primary` → `AppTheme.colors.primary`.
If a token is missing, suggest a new entry for the theme extension instead of hardcoding hex codes.

### Spacing
Map `spacing.xs` → `AppSpacing.xs`. 
If raw numeric values are detected (e.g., `12.0`), convert them into the nearest standard spacing token.

### Typography
Map `font.heading` → `AppTypography.heading`. 
Do not generate inline `TextStyle` objects; all typography must be centralized.

### Radius & Elevation
Map `radius.sm` → `AppRadius.sm`. 
Map `shadow.card` → `AppShadow.card`.
Avoid inline `BorderRadius.circular()` or `BoxShadow` definitions.

## Style Normalization

1.  **Remove duplicates**: Consolidate repetitive inline styles into a single reference.
2.  **Pattern Detection**: Identify styling patterns that appear across multiple components and suggest them as reusable "Style Candidates".
3.  **Token Missing Strategy**: If a value has no matching token:
    - Suggest a descriptive token name.
    - Reference a placeholder token.
    - DO NOT embed the raw value.
    - Example: `unknown spacing 12` → `token:AppSpacing.custom_12`.

## Output Format

The output is a modified UI tree where `style` blocks contain token references instead of raw data.

### Example:
```json
{
  "component": "button",
  "style": {
    "color": "AppTheme.colors.primary",
    "padding": "AppSpacing.md",
    "text_style": "AppTypography.button"
  }
}
```

## Completion Criteria

The skill is successful when:
1.  The UI styling is 100% tokenized.
2.  Flutter theme compatibility is ensured.
3.  No hardcoded design values (colors, margins, sizes) remain in the tree.
