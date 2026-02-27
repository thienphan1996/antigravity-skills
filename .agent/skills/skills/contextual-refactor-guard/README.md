# 🔥 contextual_refactor_guard

The "Intelligence" layer that ensures high-speed AI generation respects your unique project history and internal standards.

## Overview

The `contextual_refactor_guard` skill is designed to prevent "Alien Architecture" in your project. It stops the AI from introducing patterns that, while theoretically "clean," don't match the way your app is actually built.

It specializes in projects with local packages (like `my_finance`), specific resource handling (like your `Strings` and `ColorRes` classes), and strict version constraints.

## Key Features

- **Project Pulse Check**: It reads your `pubspec.yaml` and `lib/res` folders to understand your "Design Language" and "Tech Stack" before suggesting any code.
- **Resource Mapper**: Automatically swaps hardcoded strings and colors for your existing static resource references.
- **Dependency Sentinel**: Detects version locks (e.g., `analyzer` or `sdk` constraints) to ensure suggested code is actually runnable in your environment.

## When to Use

Use this skill whenever you are adding a new feature to an existing project to ensure it blends in perfectly.

**Example Prompt:**
> "Apply the `contextual_refactor_guard` to the new Profile screen. Make sure it uses our `Strings` class and components from the `my_finance` package."

## Benefits

- **Zero Integration Friction**: Code works immediately with your navigation and theme.
- **Maintainable Code**: No messy "mixed-architecture" features.
- **Safe Development**: No more broken builds due to version-incompatible code generation.
