# Flutter Architecture Guide

This document explains how to apply the rules defined in `AGENTS.md`.

- `AGENTS.md` = strict generation rules
- This file = interpretation, patterns, and examples

---

## Interpretation Guidance

- This guide explains intent, not strict enforcement.
- Do not introduce abstraction unless clearly required.
- Prefer simple, correct implementations within this structure.
- When in doubt, choose clarity and minimalism.

---

## Minimality Principle

- Choose the smallest implementation that satisfies:
  - architecture rules
  - feature requirements
- Prefer small duplication over incorrect abstraction.

---

## 1. Architecture Summary

Flat, feature-first architecture:

UI → Cubit/Bloc → Repository → External systems

Pure logic lives in:
- `shared/` (reusable)
- feature `logic/` (local)

No domain layer.

---

## 2. Why This Structure

Optimizes for:

- explicit ownership
- low ceremony
- easy navigation
- strong separation
- testability without extra layers

Avoids:

- logic in widgets
- Cubits becoming services
- repositories owning business rules
- premature abstraction

---

## 3. Feature Layout

```text
lib/features/<feature_name>/
├── <feature_name>.dart
├── cubit/
├── data/
├── logic/
├── models/
├── view/
└── widgets/
```

### Folder Responsibilities

- `cubit/` → orchestration only
- `data/` → repositories + integration
- `logic/` → pure Dart rules
- `models/` → typed models
- `view/` → pages/screens
- `widgets/` → UI components

`shared/` → reusable pure Dart logic only

---

## 4. UI Responsibilities

### Allowed

- render state
- dispatch intent
- react to state
- compose UI

### Forbidden

- calling repositories
- calculations
- parsing
- validation
- business logic
- side effects in `build()`

---

## 5. Cubit / Bloc Responsibilities

### Allowed

- coordinate flow
- call repository
- call pure logic
- emit state
- handle async safety

### Forbidden

- business rules
- formatting
- parsing
- validation
- calculations

Cubit = orchestration only.

---

## 6. Repository Responsibilities

### Allowed

- API / DB / storage access
- mapping external → internal models

### Forbidden

- business rules
- UI logic
- filtering for UI
- sorting for presentation

Repository = data layer only.

---

## 7. Pure Logic Placement

### Shared (`shared/`)

- reusable across features
- no dependencies on features

### Feature-local (`logic/`)

- feature-specific rules

### Examples

- validators
- formatters
- calculators
- parsers

---

## 8. State Modeling

### Rules

- single immutable state class
- enum-based status
- explicit fields
- no subclasses

### Status

- `initial`
- `loading`
- `success`
- `error`

---

## 9. Error Modeling

### Good

- typed errors
- explicit categories
- recoverable vs unrecoverable

### Avoid

- `bool hasError`
- raw exceptions
- string-based logic

---

## 10. Transient UI Events

Must be:

- explicit
- predictable
- consumable

### Examples

- snackbar
- navigation
- dialogs

Never:
- stored as mutable fields
- triggered in `build()`

---

## 11. Complex Flows

Do NOT create extra states.

Use fields instead:

- `isRefreshing`
- `isLoadingMore`
- `hasReachedEnd`

Keep one state class.

---

## 12. Async Safety

Handle stale responses:

- rapid filter changes
- overlapping requests

Use:
- tokens
- sequence checks
- freshness guards

---

## 13. Dependency Injection

### Good

```dart
TodosCubit(this._repository);
```

### Bad

```dart
final repo = TodosRepository();
```

inside UI or Cubit.

---

## 14. Naming

### Good

- `EmailValidator`
- `ProfileRepository`
- `OrderCubit`

### Avoid

- Manager
- Service
- Helper
- Utils

---

## 15. Testing

### Unit

- validators
- formatters
- parsers

### Cubit

- state transitions
- flows
- retries

### Widget

- UI states
- rendering

---

## 16. Review Checklist

- UI only renders state?
- Cubit orchestrates only?
- Repository only integrates?
- Logic in proper place?
- State immutable + single?
- Errors explicit?
- Async safe?
- Naming clear?
- Dependencies injected?

---

## 17. When to Update

### Update AGENTS.md when:
- rule must be enforced strictly

### Update this guide when:
- adding explanation
- adding patterns
- clarifying usage
