# flutter_ui_generator

The final step in the design-to-code pipeline: transforming normalized, tokenized UI data into production-grade Flutter code.

## Overview

The `flutter_ui_generator` skill takes a structured UI tree (typically produced by `stitch_ui_parser` and polished by `stitch_design_token_mapper`) and generates clean, modular, and theme-compliant Flutter code. 

It enforces strict separation between the visual layer and business logic, ensuring that generated screens are easy to integrate with state management solutions like Riverpod or Bloc.

## Key Features

- **Component Auto-Extraction**: Automatically identifies complex subtrees and extracts them into reusable widgets to maintain readability and performance.
- **Theme-First Styling**: Exclusively uses your project's `AppTheme`, `AppSpacing`, and `AppTypography` tokens.
- **Stateless by Default**: Generates `StatelessWidget` or `ConsumerWidget` structures to prevent logic leakage into the UI layer.
- **Performance Optimized**: Uses `const` constructors where possible and favors builder patterns for lists and grids.

## Usage

Use this skill after you have a validated and tokenized UI tree. Provide the tree and your project's naming conventions.

**Example Prompt:**
> "Generate the Flutter code for this token-mapped UI tree. Place the main screen in `lib/pages` and extract any reusable components to `lib/widgets`. Use our `AppTheme` conventions."

## Integration Workflow

1.  **Parse**: `stitch_ui_parser` (Stitch -> Normalized Tree)
2.  **Map**: `stitch_design_token_mapper` (Normalized Tree -> Tokenized Tree)
3.  **Generate**: **`flutter_ui_generator`** (Tokenized Tree -> Flutter Code)

## Performance Checklist

- [ ] All styling uses tokens (`AppSpacing`, `AppTheme`).
- [ ] No `setState` or API calls are present.
- [ ] Large trees are broken into smaller widgets.
- [ ] `const` keywords are applied liberally.
- [ ] Naming follows `<Feature><Component>Widget` pattern.
