# ObsidianGHCP

Keep reusable Copilot instructions in Git and private notes elsewhere. The [setup script](Setup-Vault.ps1) copies blank Markdown templates and workspace customizations. It does not read accounts, install connectors, start jobs or configure sync.

## Start a private workspace

1. Use PowerShell 5.1+ or PowerShell 7. From this checkout choose a **new**, private directory outside all repositories and shared or synced locations. Use a normal directory, not a link or junction.

   ```powershell
   .\Setup-Vault.ps1 -WorkflowRoot ..\PrivateWorkspace
   ```

2. Open that new workspace in VS Code with GitHub Copilot Chat and workspace prompt files and agent skills enabled. Open **only its `Vault` subfolder** as an Obsidian vault. No Obsidian plugin is required. Without PowerShell, copy [Vault](templates/Vault), [Brain](templates/Brain), [.github/prompts](.github/prompts) and [.github/skills](.github/skills) into the same relative layout without the `templates` prefix. Create the empty folders listed in [Start here](templates/Brain/Start.md) and a workspace `.gitignore` containing `*`.
3. In the private copy, set timezone, scope and review rules in [Preferences](templates/Brain/Preferences.md). Register only permitted sources. Start with `/resume` and a preview. If slash commands or skills are unavailable, attach the corresponding prompt, skill and Start instructions manually. Stop if the client cannot access the private workspace or enforce the intended permissions.
4. Keep approved edits local to `Vault` and `Brain`. Back up privately. Ignore rules are not access controls. Never commit runtime folders, exports, settings, logs, drafts or filled templates. Copilot may process context remotely; use only data permitted by your policies. For upgrades, compare new blank files in a fresh workspace; merge instructions selectively, never replace populated notes.

## Run a workflow

Invoke a prompt with a scope, date range and timezone where relevant, and `preview` or `apply locally`. Preview is the default. Use only in the **private copy**, not this checkout.

| Prompt | Input and result |
| --- | --- |
| [review-meetings](.github/prompts/review-meetings.prompt.md) | Selected occurrences and available artifacts -> dated meeting notes and attendance confidence |
| [review-messages](.github/prompts/review-messages.prompt.md) | Selected mail, group chat or direct chat threads -> discussion changes |
| [update-brief](.github/prompts/update-brief.prompt.md) | A selected source, inbox item or correction and primary project -> evidence and decision diff |
| [review-period](.github/prompts/review-period.prompt.md) | Day or week and boundaries -> journal, dashboard and carryover |
| [attention](.github/prompts/attention.prompt.md) | As-of time and reminder window -> changed actions, decisions and blockers |
| [resume](.github/prompts/resume.prompt.md) | Resume or hand off -> next safe step, gaps and checkpoints |
| [lint-vault](.github/prompts/lint-vault.prompt.md) | Selected folders -> findings and proposed repairs |
| [prepare-draft](.github/prompts/prepare-draft.prompt.md) | Audience and purpose or confirmed time inputs -> private draft only |

**Offline walkthrough:** In a blank private copy, run `/update-brief preview: use only this hypothetical statement for <project>: a proposal is pending review; owner and date unknown`. Expect a proposed brief baseline and open question, no decision, deadline or file write. Authorize local application with a stable source label, then replay it: no duplicate notes or actions. Run `/review-period day preview, local notes only` with a date and zone, then `/lint-vault` and `/resume handoff preview`. An invite alone must never produce a time row.

**Access:** Local Markdown works with selected files and file-read permission; applying changes requires local write permission. Live calendar, attendance reports, meeting chat, recap, transcript, mail, group chat, direct chat and document reads each require an approved connector with the corresponding read scope. Availability of one does not imply any other. Selected excerpts or exports work instead, with partial coverage. Missing access is a gap, not an empty result. See [playbooks and optional schedules](templates/Brain/Playbooks.md).

## Original wiki mode

For the separate wiki-only layout, run `..\checkout\Setup-Vault.ps1 -VaultPath .\Vault` from a private workspace, replacing `checkout` with the sibling checkout folder. The default installs the [wiki prompt](prompt/obsidian-vault.prompt.md) in the current workspace; `-PromptScope global` selects the VS Code user prompt location. Select the private folder in chat; no path is embedded. Existing files are preserved, including older prompts: review and replace path-bearing copies privately. Use `/obsidian-vault` to ingest, query, process inbox, lint or update the daily note and hot cache. This mode does not install the project workflows or migrate existing notes.

## License

MIT
