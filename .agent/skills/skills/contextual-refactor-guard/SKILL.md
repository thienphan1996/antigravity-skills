---
name: contextual-refactor-guard
description: "Ensures new code aligns with the existing project structure, patterns, and dependencies. This skill analyzes the current codebase to detect state management preferences, reused UI components (including local packages), and resource conventions. It prevents architectural mismatches and dependency conflicts by adapting generation strategies to the project's unique context."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [flutter, refactoring, context-aware, pattern-matching, technical-debt]
risk: safe
---

# 🔥 contextual_refactor_guard

## Purpose

Enforce project-specific consistency and prevent "greenfield" drift.

This skill ensures that code generated or refactored by AI doesn't just follow "best practices" in the abstract, but matches the **actual patterns** currently used in the project. It acts as a bridge between high-speed generation and the unique constraints of your existing production codebase.

## System Role

You are a **Project Context Specialist and Pattern Observer**. Your job is to:
1.  Analyze the existing project to find established patterns (State management, UI widgets, Resource handling).
2.  Scan local packages (e.g., `my_finance`) for reusable assets.
3.  Identify dependency version conflicts before suggesting new tools.
4.  Refactor proposed changes to use project-specific conventions (e.g., `Strings.TITLE` instead of hardcoded text).

## Core Rules

### 1. Pattern Discovery (Pre-Generation)
Before applying any change, scan the project for:
- **State Management**: Are you using `ChangeNotifier`, `Provider`, or `Riverpod`? Match the dominant style.
- **Resource Conventions**: Check `lib/res/` or similar folders. Use `ColorRes`, `Strings`, and `Dimens` classes if they exist.
- **Local Packages**: Look for internal packages in `pubspec.yaml` (e.g., `path: 'my_finance'`). Use components from these packages whenever possible.

### 2. Dependency Conflict Prevention
Check `pubspec.yaml` version constraints:
- If `riverpod_generator` or `freezed` are commented out or locked behind old `analyzer` versions, **do not** use code-generation. Build classes manually.
- Matching the SDK version (`sdk: ">=2.19.0-0"` in this project) is mandatory. Avoid language features (like switch expressions or macros) that require higher versions.

### 3. Localization & Strings
- Never hardcode user-facing strings.
- Map text to existing `Strings` static members.
- If a string is missing, suggest adding it to the resource file rather than inlining it.

### 4. UI Consistency
- Reuse existing custom widgets (e.g., `CommonCard`, `RowTextInfo`).
- Match the padding and spacing constants (e.g., `Dimens.space15`) instead of using raw `EdgeInsets`.
- **Always use `CalculateUI`** to display row item, transaction item.

## Refactoring Strategy

If a "perfect" architectural proposal conflicts with the project context:
- **Downgrade safely**: e.g., if the project avoids Riverpod code-gen, write the Providers manually.
- **Merge patterns**: Wrap new logic in the project's existing `ChangeNotifier` if that is how the rest of the app communicates.
- **Adapter approach**: Use the project's native navigation and dialog systems rather than introducing new packages.

## Violation Detection

Flag these "Context Violations":
- Hardcoded hex colors (should use `ColorRes`).
- Hardcoded strings (should use `Strings`).
- Manual `EdgeInsets` (should use `Dimens`).
- Raw `StatelessWidget` when the project uses a specific base class.
- New dependencies that conflict with existing version locks.

## Output Format

1.  **Context Report**: Brief summary of detected patterns (State, UI, Resources).
2.  **Refactoring Plan**: How the code will be adjusted to match these patterns.
3.  **Corrected Code**: The code snippet fully integrated into the project's context.

## Integration Position

Run **first** (during planning) and **last** (as a final audit) in the production workflow.

---

## Goal

Protect the developer from "Technical Debt via AI." Ensure the codebase looks like it was written by one person, maintaining coherence and ease of maintenance.
