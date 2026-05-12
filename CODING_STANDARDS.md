# Coding Standards

Applies to all GDScript in this project. Identical to the standards in `miniature-armada` (Repo 1).

## File Structure

- `class_name` before `extends` at the top of every file.

## Type Annotations

- All function parameters, return types, and member variables must have explicit type annotations — never rely on inference alone.
- Local variables use explicit types (`var x: int = 0`), not walrus-style inference (`var x := 0`), unless the type is unambiguously obvious from the right-hand side (e.g. a constructor call).
- `for` loop variables from `range()` must be explicitly typed: `for i: int in range(n)`.
- Explicit casts at type boundaries — e.g. `float(q)` when passing an `int` to a `float` parameter.

## Named Constants (No Magic Numbers)

Every hard-coded number used in logic or an algorithm must be extracted to a named constant or variable whose name states its purpose.

## Error Handling

- Error cases use `Global.logerr("FunctionName", "message")` — never `assert` or bare `print`.

## Comments

- Default to writing no comments. Only add one when the WHY is non-obvious.
- TODOs must include initials and date: `# TODO [RCT 2026-05-11]: ...`
