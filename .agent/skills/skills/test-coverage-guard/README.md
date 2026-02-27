# 🔥 test_coverage_guard

Ensure your Flutter code isn't just "complete," but "correct" and "protected."

## Overview

The `test_coverage_guard` skill is your final line of defense against regressions. It audits your Flutter features to ensure they are architected for testability. It doesn't just look for high coverage numbers—it looks for **quality tests** that verify behaviors, manage async lifecycles, and handle edge cases.

## Key Principles

- **Utility Over Metrics**: We care about testing the success, failure, and loading states, not just covering 100% of trivial getters.
- **Dependency Isolation**: Ensures every controller and repository can be tested in isolation using Riverpod overrides.
- **Behavior-Driven**: Focuses on state transitions and user-outcomes rather than internal implementation details.

## Core Capabilities

- **Untestable Code Detection**: Flags hardcoded dependencies or static coupling that prevents clean testing.
- **Async Verification**: Ensures that `AsyncValue` flows are fully exercised, especially error and retry paths.
- **Template Generation**: Provides ready-to-use test scaffolds for quickly filling coverage gaps.

## Usage Example

**Prompt:**
> "Audit the `Auth` feature with `test_coverage_guard`. Check if we have covered the login failure case and if the repository is injectable."

## Integration Cycle

1.  **Generate**: `flutter_ui_generator`
2.  **Wire**: `riverpod_state_wiring`
3.  **Audit Architecture**: `architecture_guard`
4.  **Audit Stability**: **`test_coverage_guard`** (This Skill)

By adding this to your workflow, you ensure that every feature delivered is not only visually and structurally sound but also stable for the long term.
