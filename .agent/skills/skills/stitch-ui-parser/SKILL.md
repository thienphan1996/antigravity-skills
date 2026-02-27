---
name: stitch-ui-parser
description: "Parses Google Stitch MCP UI schemas and converts them into a normalized, platform-agnostic UI structure ready for Flutter widget generation. This skill focuses on transformation and validation of the UI tree, ensuring clean separation between design data and implementation logic. It maps Stitch-specific types to standard layout components like column, row, and stack, and extracts semantic roles and design tokens without generating Flutter code or business logic."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [ui-parsing, flutter, stitch-mcp, normalization, design-to-code]
risk: safe
---

# stitch_ui_parser

## Purpose

Parse Stitch MCP UI schema and convert it into a normalized UI structure ready for Flutter widget generation.

This skill **DOES NOT** generate Flutter code. It only transforms and validates the UI tree.

## When to Use This Skill

Use this skill when:
- You need to bridge the gap between Google Stitch designs and your Flutter codebase.
- You have fetched screen data (JSON/HTML/CSS) from Stitch and want a clean, structured representation.
- You want to validate the UI hierarchy of a Stitch export before generating widgets.
- You want to replace hardcoded design values with project-specific design tokens.

## Input

- **Stitch MCP schema**: JSON or structured data representing the screen.
- **Component hierarchy**: Parent-child relationships from the Stitch export.
- **Design tokens**: (Optional) Mapping for colors, spacing, and typography.
- **Layout metadata**: Viewport sizes, platform targets, and responsive hints.

## Core Rules

1.  **No Flutter Generation**: Do not output `.dart` files or widget code. Return only structured data.
2.  **Logic Separation**: Do not modify or infer business logic. Focus purely on UI structure.
3.  **State Ignorant**: Do not assume any state management (Provider, Bloc, etc.).
4.  **Layout Normalization**: Map all Stitch layout types to the following standard set:
    - `column`
    - `row`
    - `stack`
    - `scroll`
    - `list`
    - `grid`
5.  **Component Reuse**: Identify and flag candidates for reusable UI components.
6.  **Tokenization**: Replace raw hex or pixel values with design token references if a token system is provided.
7.  **Validation**:
    - Ensure no circular hierarchy.
    - Ensure no duplicated IDs.
    - Validate nesting rules (e.g., scroll inside non-fixed height).

## Component Mapping Table

Map Stitch types into normalized semantic components:

| Stitch Type   | Normalized Type |
| :------------ | :-------------- |
| Container     | container       |
| VStack        | column          |
| HStack        | row             |
| ZStack        | stack           |
| ScrollView    | scroll          |
| Button        | button          |
| Text          | text            |
| Image         | image           |
| Input         | input           |
| Card          | card            |

## Interaction Parsing

Extract the following metadata from interactive elements:
- `onTap` / `onPressed` intent.
- `onSubmit` for forms.
- Navigation targets (e.g., "opens Screen B").
- Form field intent (e.g., "email", "password").

Return these as interaction metadata, not as code implementations.

## Design Token Handling

If a design system is provided:
- Use token references (e.g., `color.primary` -> `token:primary_color`).
- Use spacing tokens (e.g., `spacing.md` -> `token:spacing_md`).
- Use typography tokens (e.g., `font.heading` -> `token:text_style_heading`).

Never output raw hex or pixel values unless the corresponding token is missing.

## Output Structure

The skill returns a normalized UI tree in JSON format.

### Schema Fields:
- `component_type`: The normalized type from the mapping table.
- `layout_type`: The layout container behavior.
- `children`: Array of child components.
- `styling_tokens`: Map of design tokens applied to the component.
- `semantic_role`: The purpose of the element (e.g., "title", "action_button").
- `interaction_metadata`: Description of interactivity.

## Completion Criteria

The skill is successful when:
1.  The UI tree is fully normalized and validated.
2.  The output structure is clean and ready for a secondary "generation" step.
3.  Design and logic are completely separated.
4.  Standard layout primitives are used throughout.
