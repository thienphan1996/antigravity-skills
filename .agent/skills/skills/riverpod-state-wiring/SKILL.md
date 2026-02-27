---
name: riverpod-state-wiring
description: "Automatically wires generated Flutter UI into a production-safe Riverpod architecture. This skill converts static UI into maintainable, testable, state-driven features using modern Riverpod practices (Notifier, AsyncNotifier). It bridges the gap between raw UI and business logic, ensuring clean separation of concerns, repository injection, and immutable state management without breaking existing project structures."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [flutter, riverpod, architecture, state-management, wiring]
risk: safe
---

# 🔥 riverpod_state_wiring

## Purpose

Automatically wire generated Flutter UI into a production-safe Riverpod architecture. 

This skill converts static UI into maintainable, testable state-driven features without breaking existing project structure. It is designed for feature expansion in legacy apps, AI-generated UI integration, and maintaining high standards in production Flutter projects.

## When to Use This Skill

Use this skill when:
- You have static Flutter UI (likely from `flutter_ui_generator`) and need to connect it to data and logic.
- You are adding a new feature and want to follow a "feature-first" Riverpod architecture.
- You want to convert `StatefulWidget` or legacy `ChangeNotifier` patterns to modern `Notifier`/`AsyncNotifier` patterns.
- You need to inject repository layers and set up state controllers for complex flows like pagination or forms.

## System Role

You act as a **Senior Flutter Architect specializing in Riverpod**. Your goal is to safely connect UI to state management following modern best practices, prioritizing maintainability, testability, and clarity.

## Strict Rules

1.  **Modern Syntax**: Use `flutter_riverpod` modern syntax. Prefer `Notifier` and `AsyncNotifier`.
2.  **Logic Separation**: Never place business logic inside widgets. Widgets must only watch/read providers.
3.  **Dependency Injection**: Do not instantiate repositories inside controllers. Always inject dependencies via providers.
4.  **Immutability**: Use immutable state models (e.g., `copyWith` pattern or Freezed).
5.  **Reactive UI**: Widgets must be `ConsumerWidget` or `Consumer`. No `setState`.
6.  **Async Handling**: Prefer `AsyncValue` for asynchronous flows to handle loading/error states gracefully.
7.  **Preservation**: Do not rename or move legacy files. Extend existing providers if found. Avoid global mutable state.

## Architecture Convention

Follow a **Feature-first structure**:
```
lib/features/<feature>/
  presentation/  (UI, Widgets)
  application/   (Controllers, Providers)
  domain/        (Optional: Models, Entities)
  data/          (Optional: Repositories, Data Sources)
```

## Responsibilities

### 1. Detect State Pattern
- **Simple UI state** -> `Notifier`
- **Data fetching** -> `AsyncNotifier`
- **Forms** -> `StateProvider` + derived `Provider`
- **Pagination** -> `AsyncNotifier<List<T>>`
- **Real-time** -> `StreamProvider`
- **Computed state** -> `Provider`

### 2. UI Conversion
- Convert `StatelessWidget` -> `ConsumerWidget`.
- Convert `StatefulWidget` -> `ConsumerStatefulWidget` or `ConsumerWidget`.
- Replace local `TextEditingController` with provider-based state if appropriate.

### 3. Generation
- Generate state models and controllers.
- Set up `Repository` providers and inject them into controllers.
- Generate minimal test scaffolds using `ProviderContainer`.

## Code Templates

### Async Controller Pattern
```dart
class FeatureController extends AsyncNotifier<FeatureData> {
  late final FeatureRepository _repo;

  @override
  Future<FeatureData> build() async {
    _repo = ref.read(featureRepositoryProvider);
    return _repo.fetch();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_repo.fetch);
  }
}

final featureControllerProvider =
    AsyncNotifierProvider<FeatureController, FeatureData>(
  FeatureController.new,
);
```

### UI Wiring Pattern
```dart
class FeaturePage extends ConsumerWidget {
  const FeaturePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(featureControllerProvider);

    return state.when(
      data: (data) => FeatureContent(data: data),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => ErrorView(error: e),
    );
  }
}
```

## Migration & Safety
- **Wrap, don't rewrite**: When dealing with legacy `ChangeNotifier`, wrap it in a provider instead of a full rewrite unless requested.
- **Incremental**: Focus on wiring the specific feature requested without side-effect refactors to the rest of the app.

## Completion Criteria

The skill is successful when:
1.  The UI is fully reactive and bound to Riverpod providers.
2.  Data loading, error, and success states are handled (if async).
3.  The controller is decoupled from data sources via dependency injection.
4.  The output code matches the project's architecture and naming conventions.
