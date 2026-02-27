# stitch_ui_parser

A specialized utility for parsing and normalizing Google Stitch UI schemas for use in Flutter development.

## Overview

The `stitch_ui_parser` skill acts as an intermediary between the design output of Google Stitch and the production-ready code in Flutter. It takes complex, often raw, UI hierarchical data from Stitch and transforms it into a clean, normalized JSON structure.

This structure identifies semantic roles, maps layout primitives, and applies design tokens, making it trivial for a subsequent agent to generate consistent Flutter widget code.

## Key Features

- **Semantic Mapping**: Automatically identifies titles, avatars, primary actions, and more from design attributes.
- **Layout Normalization**: Converts `VStack`, `HStack`, and `ZStack` into universal `column`, `row`, and `stack` primitives.
- **Token Injection**: Swaps raw hardcoded colors and dimensions for project-specific design tokens.
- **Validation Suite**: Checks for infinite loops, duplicate IDs, and invalid UI nesting before returning results.

## Usage

Trigger this skill when you have a design from Stitch (either via project ID or raw JSON) and you want to prepare it for implementation in Flutter.

**Example Prompt:**
> "Parse the 'Profile Screen' from Stitch project 17657116323088435267 into a normalized UI tree. Use our existing color and spacing tokens."

## Output Example

```json
{
  "screen": "profile_screen",
  "layout": {
    "type": "column",
    "scrollable": true,
    "children": [
      {
        "type": "image",
        "semantic_role": "avatar",
        "style_token": "avatar_large"
      },
      {
        "type": "text",
        "semantic_role": "title",
        "style_token": "typography_heading"
      },
      {
        "type": "button",
        "semantic_role": "primary_action",
        "interaction": {
          "action": "navigate",
          "target": "edit_profile"
        }
      }
    ]
  },
  "reusable_candidates": [
    "profile_header",
    "primary_button"
  ]
}
```

## Related Skills

- `stitch-ui-design`: For crafting the initial prompts in Google Stitch.
- `flutter-expert`: For eventually converting the normalized tree into real Flutter widgets.
