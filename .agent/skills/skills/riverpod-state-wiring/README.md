# 🔥 riverpod_state_wiring

The architectural bridge that transforms static Flutter UI into production-ready, state-driven features using modern Riverpod.

## Overview

The `riverpod_state_wiring` skill is designed to take the visual output from the UI generation phase and "bring it to life." It follows a strict "logic-out-of-widgets" philosophy, ensuring that your app remains testable, scalable, and easy to debug.

By acting as a **Senior Flutter Architect**, this skill ensures that new features integrate seamlessly into existing projects without introducing technical debt or breaking established patterns.

## Key Capabilities

- **Intelligent Pattern Detection**: Automatically chooses between `Notifier`, `AsyncNotifier`, `StreamProvider`, or `StateProvider` based on the feature requirements.
- **Clean Dependency Injection**: Sets up Repository providers and injects them into controllers, following the feature-first architecture.
- **Async Safety**: Implements the `when` pattern for `AsyncValue` to handle loading and error states consistently.
- **Legacy Compatibility**: Provides safety-first strategies for integrating new Riverpod features into apps that might still use `setState` or `ChangeNotifier`.

## Workflow Integration

This is the final stage of the **Stitch-to-Production** pipeline:

1.  **Parse**: `stitch_ui_parser`
2.  **Map**: `stitch_design_token_mapper`
3.  **Generate**: `flutter_ui_generator`
4.  **Wire**: **`riverpod_state_wiring`** (Current Stage)

## Usage Example

**Prompt:**
> "Wire up this 'LoginScreen' using Riverpod. Use an `AsyncNotifier` for the login process, connect it to the `AuthRepository`, and handle the loading state on the button."

## Architecture Layout

When this skill runs, it typically generates or updates the following in your `features/` directory:

- `/application`: Controllers and Providers.
- `/presentation`: UI conversion to `ConsumerWidget`.
- `/data`: (If needed) Repository injection points.
- `/domain`: (If needed) Immutable state models.
