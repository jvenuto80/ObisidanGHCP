# Review playbooks

## Collect and recover

1. Confirm the allowed streams, scope, zone and half-open window `[start, end)`. Freeze end at run start for monitoring. Use the approved starting boundary on first run. Keep mail, each chat scope, calendar, attendance, meeting chat, recap, transcript and documents independent in Sources.
2. Read from the last contiguous completed boundary minus the configured overlap, never before approved scope. Include modification times as well as event times. Page to exhaustion, checking coverage, truncation, access and delayed artifacts. Revisit pending occurrences and periodically reconcile older approved ranges for late edits, renamed threads and moves. Do not infer deletion from absence.
3. Match stable source item plus occurrence and revision, not subject, title or file name. Without stable keys compare scope, time, role and normalized content; hold ambiguous matches for review. Skip unchanged items. Update an existing note on edits or renames, preserve previous decisions and record corrections. Merge corroboration across channels into one outcome, retaining distinct evidence keys.
4. Never bridge gaps. For partial exports, denied access, missing pages, interrupted writes or uncertain completeness keep the affected boundary unchanged, record missing range and retry step, and continue healthy streams. Retry oldest gap first with overlap, recheck duplicates and verify persisted notes before advancing through contiguous complete windows only. A successful empty *complete* window may advance. A one-off search cannot establish monitoring coverage.

## File evidence

Assign one primary project, or hold for clarification. Use `YYYY-MM-DD-<stable-key>.md` in meetings or discussions; keep original path on rename. Reuse a library note for general knowledge. Record the source key, locator, observed time and confidence per claim: **confirmed** (direct authoritative evidence), **reported** (indirect or generated summary), **uncertain** (inference, incomplete or disputed). Distinguish event time from discovery time. Surface conflicts side by side; never turn silence into agreement.

Use the project-brief skill for meaningful changes. Preserve the approved baseline, human annotations and historical decisions. Link only dependencies that change timing, scope or outcome. Never copy operational logs or registry rows into the human graph.

## Attention

Surface only a new or materially changed decision, request, risk, blocker, ownership or deadline, a newly crossed reminder window or a coverage failure that affects a decision. Compare with Commitments and Handoff; suppress unchanged, acknowledged, snoozed or resolved reminders. Respect quiet hours. Return in the local response only:

`Primary project | change and impact | next action | owner or unknown | deadline and zone or unknown | confidence and evidence`

Record surfaced state only after actual local delivery is confirmed; never mark a preview delivered. Otherwise stay quiet on routine checks. Always disclose incomplete coverage in a requested report.

## Optional scheduling recipes (disabled)

These are examples for a separately approved scheduler or manual use, not installed jobs. Confirm timezone, scopes, overlap, quiet hours, allowed local changes and retention first. Prevent concurrent runs. Pause on permission changes. Use preview until reviewed; previews do not persist progress.

| Example local cadence | Private prompt sequence |
| --- | --- |
| Weekdays every two hours in a selected window | `/resume`, then `/review-meetings` and `/review-messages` for approved scopes with one day overlap; hand off gaps |
| Weekdays before the day's review | `/attention` for newly overdue or due within one day, local records only |
| End of day or week | `/review-period` for the selected day or week, then `/resume handoff` |

Do not enable outbound notifications, calendar reminders or external writes. Disable the schedule in its host to stop; resume from verified boundaries, never from the scheduled time.
