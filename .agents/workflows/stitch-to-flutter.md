---
description: 🔥 Stitch to Flutter Production Workflow — Antigravity
---

name: flutter_stitch_production_v3
description: >
  Enterprise Flutter production workflow with Stitch semantics,
  contextual refactor protection, guarded generation,
  Riverpod wiring, and Dart MCP validation.

mode: incremental
strict_validation: true
loop_protection: enabled

globals:
  ui_source_of_truth: stitch
  validation_engine: dart_mcp
  architecture_style: flutter_riverpod
  hallucination_policy: zero

rules:
  - never_overwrite_existing_features
  - preserve_architecture
  - incremental_diff_only
  - stitch_semantics_are_truth
  - no_business_logic_in_ui
  - validate_every_phase

# ============================================================
# PHASE -1 — Prompt Enhancement
# ============================================================

- id: enhance_prompt
  skill: enhance-prompt
  input:
    - project_context_report.md
  purpose: >
    Align generation prompts with discovered project context.
  output:
    - enhanced_generation_prompt.md

# ============================================================
# PHASE 0 — Stitch Semantic Parsing
# ============================================================

- id: stitch_semantic_parse
  skill: stitch_ui_parser
  config:
    stitch_skills_enabled: true
    semantic_annotation: true
  output:
    - semantic_ui_tree.json
    - design_tokens.json
  validation:
    engine: dart_mcp
    level: structure_only

# ============================================================
# PHASE 0.5 — Design Documentation
# ============================================================

- id: design_documentation
  skill: design-md
  input:
    - semantic_ui_tree.json
    - design_tokens.json
  output:
    - design_spec.md

# ============================================================
# PHASE 1 — Flutter UI Generation
# ============================================================

- id: flutter_ui_generation
  skill: flutter_ui_generator
  input:
    - semantic_ui_tree.json
    - enhanced_generation_prompt.md
    - project_context_report.md
  constraints:
    stateless_preferred: true
    token_based_styling: true
    forbid:
      - networking
      - business_logic
      - direct_api_calls
  validation:
    engine: dart_mcp
    checks:
      - syntax
      - lint

# ============================================================
# PHASE 1.5 — Stitch Loop Validation
# ============================================================

- id: stitch_loop_validation
  skill: stitch-loop
  input:
    - semantic_ui_tree.json
    - generated_flutter_ui
  behavior:
    if_mismatch:
      - regenerate_affected_widgets
      - dart_mcp_revalidate
  max_iterations: 3

# ============================================================
# PHASE 2 — Design Token Mapping
# ============================================================

- id: design_system_mapping
  skills:
    - design_token_mapper
  input:
    - design_tokens.json
    - project_context_report.md
  rules:
    forbid_hardcoded_styles: true
  validation:
    engine: dart_mcp

# ============================================================
# PHASE 3 — Riverpod State Wiring
# ============================================================

- id: riverpod_state_wiring
  skill: riverpod_state_wiring
  config:
    isolate_business_logic: true
    async_safe: true
  validation:
    engine: dart_mcp
    checks:
      - type_safety

# ============================================================
# PHASE 4 — Architecture Guard
# ============================================================

- id: architecture_validation
  skill: architecture_guard
  autofix: minimal
  validation:
    engine: dart_mcp
    level: structural

# ============================================================
# PHASE 5 — Test Coverage Guard
# ============================================================

- id: test_protection
  skill: test_coverage_guard
  config:
    scaffold_missing_tests: true
  validation:
    engine: dart_mcp

# ============================================================
# PHASE 6 — Context Final Audit (NEW)
# ============================================================

- id: contextual_final_audit
  skill: contextual-refactor-guard
  purpose: >
    Ensure final output respects project conventions.
  config:
    mode: enforcement
    violation_blocking: true
  validation:
    engine: dart_mcp

# ============================================================
# FINAL VALIDATION
# ============================================================

- id: final_validation
  action: dart_mcp_full_validation
  required: true

completion:
  success_conditions:
    - stitch_loop_passed
    - context_guard_passed
    - dart_mcp_pass
    - architecture_guard_pass
    - tests_compile

failure_behavior:
  halt_pipeline: true
  require_manual_review: true

commit_policy:
  incremental_commit: true
  require_validation_pass: true