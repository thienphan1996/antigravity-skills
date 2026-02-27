---
name: flutter-ui-generator
description: "Generates production-safe, theme-compliant Flutter UI code from normalized and token-mapped UI trees. This skill focuses exclusively on the rendering layer, ensuring clean separation from business logic and state management. It adheres to strict architecture boundaries, uses centralized theme references, and optimizes for performance through widget extraction and lazy loading patterns."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [flutter, code-generation, ui, architecture, clean-code]
risk: safe
---

# flutter_ui_generator

## Purpose

Generate production-safe Flutter UI code from a normalized, token-mapped UI tree.

This skill focuses **ONLY** on UI rendering—not business logic, not state management. All output follows the Flutter architecture and the specified project theme system.

## When to Use This Skill

Use this skill when:
- You have a token-mapped UI tree (ideally from `stitch_design_token_mapper`) and are ready to generate Flutter widgets.
- You need to ensure UI code is theme-aware, reusable, and performance-optimized.
- You want to bridge design data into production-ready Flutter code while maintaining strict separation of concerns.

## Input

- **Token-mapped UI tree**: Structured JSON representing components, layout, and style tokens.
- **Project folder conventions**: Where to place screens vs. reusable widgets.
- **Existing theme system**: References to `AppTheme`, `AppSpacing`, etc.

## Core Rules

1.  **Rendering Only**: NEVER include business logic (API calls, repositories, logic calculations).
2.  **No In-Widget Logic**: UI must be stateless by default. Use `StatelessWidget` or `ConsumerWidget` (if using Riverpod).
3.  **Strict State Control**: NEVER use `setState` or internal logic. Use `StatefulWidget` ONLY when explicitly required by visual animations or lifecycle needs.
4.  **Architecture-Safe**: Respect defined project boundaries (e.g., placing widgets in `lib/presentation/widgets`).

## Widget Structure Rules

### Screen Level
- Generate clean `StatelessWidget` or `ConsumerWidget`.
- Maintain a clean `build` method without nested logic blocks.
- Follow a hierarchical layout: Widget -> Layout -> Components -> Leaf widgets.

### Component Extraction
Automatically extract subtrees into reusable widgets if:
- Layout depth exceeds 5 levels.
- A repeated subtree is detected.
- A single widget block becomes too large for readability.
- Extracted widgets must accept parameters, remain pure UI, and follow naming conventions.

## Layout & Styling Rules

Map normalized layout primitives to Flutter widgets:
- `column` → `Column`
- `row` → `Row`
- `stack` → `Stack`
- `scroll` → `SingleChildScrollView`
- `list` → `ListView` or `ListView.builder`
- `grid` → `GridView`

### Styling Restrictions
Use **ONLY** theme/token references. Never use raw literals.
- `Theme.of(context)`
- `AppSpacing.*`
- `AppTypography.*`
- `AppRadius.*`
- `AppTheme.colors.*`

## Performance & Accessibility

1.  **Const Constructors**: Prefer `const` widgets wherever possible.
2.  **Tree Splitting**: Split heavy trees to minimize rebuild impact.
3.  **Lazy Loading**: Use `ListView.builder` for dynamic or large lists.
4.  **Semantics**: Include `Semantics` or `semanticLabel` where meaningful for accessibility.
5.  **Touch Targets**: Ensure tappable areas follow standard accessibility sizing.

## Naming Conventions

- **Screens**: `<Feature>NameScreen`
- **Widgets**: `<Feature><Component>Widget`
- **Avoid Generic Names**: Do not use `CustomWidget`, `MyContainer`, or `ContainerWidget`.

## Output Requirements

Return:
- The main screen widget.
- Any extracted reusable widgets as separate class definitions.
- Organized imports.
- Zero unused code or business logic placeholders.

## Completion Criteria

The skill is successful when:
1.  The generated UI is production-ready and theme-compliant.
2.  Modular code principles are followed (proper extraction).
3.  No hardcoded design values or inline styles exist.
4.  Code is readable, optimized, and strictly follows Flutter best practices.
