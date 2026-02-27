# 🔥 architecture_guard

The final safety layer for your Flutter project, ensuring that every code change respects established architectural boundaries and production safety standards.

## Overview

The `architecture_guard` skill acts as an automated Senior Architect. It reviews your codebase (or proposed changes) to prevent "structural decay." Even with high-quality AI code generation, architecture can drift over time. This skill halts that drift by enforcing strict separation of concerns, proper Riverpod usage, and clean dependency management.

## Key Principles

- **Safety First**: Prioritizes production stability. It will never suggest a massive refactor that breaks working public APIs.
- **Minimal Intervention**: Fixes core issues with the smallest possible diff.
- **Legacy Respect**: Understands that production apps have history. It provides bridge strategies (adapters) for older code rather than blunt rewrites.

## When to Trigger

Run this skill before committing a complex feature, after generating UI with AI, or when you suspect a "code smell" is appearing in a specific feature.

**Example Prompt:**
> "Audit the `lib/features/reports` folder with `architecture_guard`. Ensure the controllers aren't leaking into the data layer."

## Integration Cycle

The suggested workflow for new features is:
1.  **Generate**: `flutter_ui_generator`
2.  **Wire**: `riverpod_state_wiring`
3.  **Audit**: **`architecture_guard`** (This Skill)

By running this audit last, you ensure that the final code committed to your repository is clean, documented, and adheres to your long-term maintenance goals.
