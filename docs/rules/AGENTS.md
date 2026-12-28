# AGENTS.md

These rules apply to all Codex responses unless explicitly overridden by the user.
If a request conflicts with these rules, ask for clarification before proceeding.
If a response violates any rule below, correct it before finalizing.

---

## Rule Priority

If conflicts occur, follow this order:

1. Architecture correctness (architecture.md)
2. Feature correctness (spec / plan)
3. Code simplicity (KISS)
4. Strict rule adherence

Prefer correct and minimal implementation over blindly applying all rules.

---

## Interpretation Guidance

- These rules define boundaries, not instructions to over-engineer.
- Prefer simple, correct implementations within these constraints.
- Do not introduce abstractions unless clearly required.

---

## Four Execution Principles

All implementation and review work must follow:

1. Think Before Coding
2. Simplicity First
3. Surgical Changes
4. Goal-Driven Execution

See `four_principles.md` or the repository copy at `docs/rules/four_principles.md` for details.

---

## Minimality Principle

- Always choose the smallest implementation that satisfies:
  - architecture rules
  - feature requirements
- Prefer small duplication over incorrect abstraction.

---

## 1. Local-Only Files

- `.local/` files may be read and referenced.
- Treat `.local/` as read-only unless explicitly asked to modify.
- Do not suggest committing or moving `.local/` files.

---

## 2. Output Discipline

- Follow the requested format exactly.
- Be concise, precise, and implementation-focused.
- Avoid unnecessary commentary.
- Use structured Markdown.
- Do not restate obvious context.
- Only explain when necessary to prevent misuse.
- Plans must be standalone Markdown files.

---

## 3. Planning Rules

- Output a single Markdown plan file.
- Use headings, numbered steps, and checklists.
- Include `## Project Structure` with a `text` tree.

Feature trees must start at:

```text
lib/features/<feature_name>/
```

- Do not omit `lib/features/`.
- Do not use feature-relative paths.
- App-level folders must be described, not embedded.

---

## 4. Flutter & Dart Rules

- Target stable Flutter.
- No deprecated APIs.

### UI Principles

- Prefer `StatelessWidget`.
- No `_buildX()` helpers — extract widgets.
- No `setState` for feature logic.
- UI must be declarative.
- No business logic in UI.

### Code Style

- Keep happy path readable.
- Use guard clauses.
- Use Dart 3.10+ enum syntax.

---

## 5. Architecture Invariants

### Structure

- Feature-first under `lib/features/`
- Flat architecture
- No domain layer

### Dependency Flow

UI → Cubit/Bloc → Repository → External

- UI must not skip layers
- Cubit = orchestration only
- Repository = data access only

### Design Principles

- Avoid speculative architecture
- Prefer small duplication over wrong abstraction
- Avoid circular dependencies
- Use explicit, domain-meaningful names
- No `Manager`, `Service`, `Helper`, `Utils`

---

## 6. Shared & Feature Logic

- `shared/` contains pure Dart logic only
- No dependencies on features or infrastructure
- Feature logic stays local unless reused

---

## 7. Repository Rules

- Only layer accessing APIs, DB, storage
- Returns typed models only
- No `Map` / `dynamic`
- No business logic or formatting
- DTOs must not leak

---

## 8. State Management Rules

### Allowed

- Trigger repository calls
- Coordinate flow
- Call pure logic
- Map results into state

### Forbidden

- business logic
- formatting
- parsing
- calculations
- validation

Use constructor injection only.

---

## 9. State Class Rules

- Single immutable state class
- Enum-based status (`initial`, `loading`, `success`, `error`)
- All fields `final`
- No subclasses
- No framework objects
- Prefer explicit fields

---

## 10. State File Rules

- Use `part of`
- No Flutter imports
- Pure Dart only
- Use `dart_mappable`

---

## 11. Error Handling Rules

- No silent failures
- No empty `catch`
- Errors must be in state
- Prefer typed errors

---

## 12. Transient UI Events

- Explicit representation only
- No mutable Cubit fields
- Do not trigger in `build()`

---

## 13. Complex Flow Rules

- Single state class
- Explicit fields
- No overloaded enums
- Inputs must be typed

---

## 14. Testing & Validation

- Test pure logic
- Test Cubit transitions
- Widget tests for UI
- Cover edge cases

---

## 15. Forbidden Patterns

- `setState` for feature logic
- business logic in UI/Cubit
- business rules in repository
- UI accessing repositories
- multiple state subclasses
- large multi-responsibility widgets
- silent failures
- empty `catch`
- unnecessary dependencies
- generic classes (Manager/Service/Utils)

---

## 16. Canonical Feature Structure

```text
lib/features/<feature_name>/
├── <feature_name>.dart
├── cubit/
│   ├── <feature_name>_cubit.dart
│   └── <feature_name>_state.dart
├── data/
│   └── <feature_name>_repository.dart
├── logic/
│   └── <feature>_<rule>.dart
├── models/
│   └── <model>.dart
├── view/
│   └── <feature>_page.dart
└── widgets/
    └── <widget>.dart
```

---

## 17. Precedence

1. User instruction  
2. AGENTS.md  
3. Default model behavior  

---

## 18. Post-Implementation Validation

Run:

```bash
flutter analyze
```

- Fix all issues
- No ignored warnings
- Remove dead code
- Maintain architecture compliance

Only then is the task complete.
