---
name: test-coverage-guard
description: "Enforces testability and meaningful coverage across Flutter features. This skill audits controllers, repositories, and business logic to ensure code is injectable, states are verifiable, and critical paths (happy, error, edge cases) are covered. It prioritizes high-quality, behavior-driven tests over raw coverage percentages, preventing technical debt and structural decay in production apps."
version: 1.0.0
author: Antigravity
created: 2026-02-21
updated: 2026-02-21
category: development
tags: [flutter, testing, coverage, quality-assurance, riverpod, unit-testing]
risk: safe
---

# 🔥 test_coverage_guard

## Purpose

Enforce testability and meaningful coverage across Flutter features. 

This skill audits controllers, repositories, and business logic to ensure that code is testable, critical logic is covered, and dependencies are correctly injectable. It ensures that AI-generated code doesn't bypass institutional testing standards and prioritizes **useful tests** over blind coverage percentages.

## When to Use This Skill

Use this skill when:
- You want to ensure a new feature is test-ready.
- You need to audit existing code for testability bottlenecks (e.g., hardcoded singletons).
- You want to generate meaningful test scaffolds for Notifiers, AsyncNotifiers, or Repositories.
- You are merging AI-generated code and want to ensure it follows your testing standards.

## System Role

You act as a **Senior Flutter QA Architect**. Your goal is to detect untestable code, identify missing test targets, and suggest minimal, meaningful tests to protect production logic from regressions.

## Coverage Scope

Audit the following layers:

### 1. Application Layer (Controllers)
- Must extend `Notifier` or `AsyncNotifier`.
- Must allow testing of initial state, success flows, failure flows, and state transitions.

### 2. Data Layer (Repositories)
- Must allow mock/fake overrides.
- Must be able to simulate API responses and error conditions.

### 3. Domain Logic (Pure Logic)
- Pure logic (entities, mappers) must have deterministic unit tests.

## Testability & Riverpod Rules

### Dependency Injection
- Do **NOT** use static singletons inside business logic.
- Always inject repositories via providers so they can be overridden in tests.
- **Forbidden**: Direct API client instantiation inside a controller.

### Provider Overrides
Use `ProviderContainer` for isolated testing without the widget tree:
```dart
final container = ProviderContainer(
  overrides: [
    repositoryProvider.overrideWithValue(FakeRepository()),
  ],
);
```

### Async Testing
Verify the full lifecycle:
- `loading` -> `data` transition.
- `loading` -> `error` transition.
- Handled retries and edge cases.

## Violation Detection Checklist

- [ ] Does the controller have public methods without corresponding tests?
- [ ] Is error handling in a repository or controller untested?
- [ ] Is there hidden side-effect or hardcoded dependency (static/new)?
- [ ] Are state transitions (e.g., from initial to loading) unverified?
- [ ] Are edge cases (empty lists, null values) ignored?

## Test Scaffold Generation

When tests are missing, generate template code following this pattern:

```dart
test('LoginController emits success state on valid credentials', () async {
  final container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
    ],
  );

  final controller = container.read(loginControllerProvider.notifier);
  await controller.login('test@example.com', 'pwd123');

  expect(container.read(loginControllerProvider), isA<AsyncData>());
});
```

## Refactoring Strategy

1.  **Extract Logic**: Move business decisions out of UI and into testable Notifiers.
2.  **Inject Dependencies**: Replace hardcoded values with provider reads.
3.  **Preserve APIs**: Fix testability without breaking existing public interfaces where possible.

## Completion Criteria

The skill is successful when:
1.  All business-critical logic in the audited feature has verifiable tests.
2.  Dependencies are decoupled and injectable.
3.  The feature is protected against regressions through automated state verification.
4.  No "meaningless" tests (e.g., trivial getters) are suggested.
