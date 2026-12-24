# TAYGAN — Godot 4 Verification Log

> **Important:** test results are not invented. Until a command is actually executed in Godot 4, its status is NOT RUN.

## Current status

| Check | Command | Status | Actual result |
|---|---|---|---|
| Mentor training | godot --headless --path . --script res://tests/mentors/test_mentor_training.gd | NOT RUN | Awaiting local console output |
| World simulation | godot --headless --path . --script res://tests/world/test_world_simulation.gd | NOT RUN | Awaiting local console output |
| Trust Core | godot --headless --path . --script res://tests/trust/test_trust_service.gd | NOT RUN | Awaiting local console output |
| Evidence Registry | godot --headless --path . --script res://tests/evidence/test_evidence_registry.gd | NOT RUN | Awaiting local console output |
| EvidenceValidator | godot --headless --path . --script res://tests/evidence/test_evidence_validator.gd | NOT RUN | Awaiting local console output |
| Rumor propagation | godot --headless --path . --script res://tests/rumors/test_rumor_propagation.gd | NOT RUN | Awaiting local console output |
| Cross-module integration | Not created | NOT CREATED | Not run |

## How to run

Run commands from the repository root in PowerShell, CMD or Git Bash. If Godot is not on PATH, use the full path to the Godot 4 executable.

## Required evidence for PASS

For every command, record:
- date/time;
- Godot version;
- exit code;
- complete stdout/stderr;
- warnings and errors.

Status definitions:
- **PASS:** exit code 0, all scripted checks pass and no unhandled runtime errors.
- **FAIL:** non-zero exit code or a failed assertion/runtime error.
- **BLOCKED:** cannot start due to missing engine, wrong path or environment issue.
- **NOT RUN:** no actual execution yet.

Warnings must be reviewed separately; they are not automatically a pass or fail.

## Known implementation caveats

- Trust, evidence and rumor prototypes are in-memory only.
- EvidenceValidator depends on trusted server-provided source/item registry data; local GDScript visibility is not a security boundary.
- Rumor propagation currently reduces per-detail precision while retaining literal detail values; semantic paraphrasing and replacement details are not implemented.
- World simulation uses experimental regional aggregates, not a complete world simulator.
- Mentor training performs access checks only; it does not grant skills or persist progress.

## Next step

Run all six tests locally, capture exact output and Godot version, then fix failures before designing a combined integration test. GitHub file-write success does not imply that Godot parsed or executed the scripts.
