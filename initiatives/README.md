# Initiatives — Corporate Record Store

One directory per initiative: `initiatives/INI-YYYY-###/`. Created by `/start-initiative`. Permanent corporate records — never delete (see CLAUDE.md, Corporate Records Retention).

## Required contents per initiative (7 documents)

| File | Template | Owner |
|---|---|---|
| `initiative-brief.md` | `templates/initiative-brief-template.md` | Chief of Staff |
| `risk-assessment.md` | `templates/risk-assessment-template.md` | Risk Officer |
| `budget-authorization.md` | `templates/budget-authorization-template.md` | CFO |
| `legal-clearance.md` | `templates/legal-clearance-template.md` | GC |
| `execution-plan.md` | `templates/execution-plan-template.md` | COO |
| `audit-evidence-package.md` | `templates/audit-evidence-package-template.md` | Internal Audit |
| `board-approval.md` | `templates/board-deck-template.md` (deck) + resolution record | Board / CEO |

## Lifecycle

- `/start-initiative` creates the directory, the brief, and a row in `registers/initiative-register.md`
- Governance commands (`/budget-request`, `/legal-review`, `/risk-assessment`, `/pre-approval`, `/governance-check`) read and write documents here by initiative ID
- `/end-initiative` verifies all 7 documents exist, marks the register row CLOSED, and moves nothing — closed initiatives stay in place as archive
