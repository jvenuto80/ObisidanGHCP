# ObsidianGHCP Integration

Turn GitHub Copilot in VS Code into an AI-powered knowledge engine for your Obsidian vault. No plugins required — just a prompt file and folder structure.

## What It Does

GitHub Copilot reads and writes directly to your Obsidian vault (it's just markdown files on disk). With a single prompt file, Copilot becomes your:

- **Knowledge ingester** — Feed it topics, URLs, files, or projects and it creates structured wiki pages with `[[wikilinks]]`, frontmatter, and cross-references
- **Query engine** — Ask "what do I know about X?" and it searches your vault, synthesizes an answer, and cites specific notes
- **Vault maintainer** — Find orphan pages, dead links, missing cross-references, empty notes
- **Session memory** — A hot cache file gives Copilot context from your last session so it picks up where you left off

## Quick Start (5 minutes)

### 1. Run the setup script

```powershell
# From this project directory
.\Setup-Vault.ps1 -VaultPath "C:\Users\YourName\Documents\Obsidian Vault"
```

This creates the folder structure, templates, index files, and the VS Code prompt file.

### 2. Open your vault in Obsidian

If you don't have Obsidian: [download it](https://obsidian.md/) → Open folder as vault → select your vault path.

### 3. Use it in VS Code

In any Copilot chat, type `#` and select **obsidian-vault** from the prompt list. Then:

| Command | What Happens |
|---------|-------------|
| **ingest [topic/URL/project]** | Creates wiki pages with wikilinks, tags, and frontmatter |
| **what do I know about X?** | Searches vault and synthesizes answer citing your notes |
| **lint the vault** | Finds orphans, dead links, empty notes, missing cross-refs |
| **process inbox** | Files everything in `inbox/` into wiki folders |
| **daily note** | Creates today's `daily/YYYY-MM-DD.md` |
| **save this** | Saves conversation highlights as a wiki note |
| **update hot cache** | Summarizes session into `wiki/hot.md` for next time |

## Vault Structure

```
Your Vault/
├── wiki/
│   ├── index.md          # Master catalog of all knowledge
│   ├── hot.md            # Recent context cache (read first each session)
│   ├── log.md            # Append-only operation log
│   ├── overview.md       # Vault stats and purpose
│   ├── concepts/         # Ideas, patterns, frameworks
│   ├── entities/         # People, tools, services, organizations
│   ├── sources/          # Ingested articles, docs, references
│   └── projects/         # Work projects, repos, deliverables
├── daily/                # Daily notes (YYYY-MM-DD.md)
├── inbox/                # Quick capture, pending filing
└── templates/            # Note templates (concept, entity, source, project, daily)
```

## How It Works

1. **Prompt file** — A `.prompt.md` file tells Copilot where your vault is and what commands are available
2. **Hot cache** — `wiki/hot.md` is updated at the end of each session with a summary, so the next session starts with full context
3. **Templates** — Each note type has a template with YAML frontmatter (type, tags, related links)
4. **Wikilinks** — All cross-references use Obsidian `[[wikilinks]]` so your graph view stays connected
5. **Index** — `wiki/index.md` is kept current as pages are created

No extensions, no APIs, no plugins — Copilot just reads and writes markdown files.

## Prerequisites

- [VS Code](https://code.visualstudio.com/) with [GitHub Copilot](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot-chat)
- [Obsidian](https://obsidian.md/) (free for personal use)
- PowerShell 5.1+ (Windows) or pwsh (cross-platform)

## Manual Setup (if you prefer)

If you don't want to run the script:

1. Copy the `templates/` folder contents into your vault
2. Copy `prompt/obsidian-vault.prompt.md` to either:
   - `<your-workspace>/.github/prompts/obsidian-vault.prompt.md` (workspace-scoped)
   - `~/AppData/Roaming/Code/User/prompts/obsidian-vault.prompt.md` (global, Windows)
3. Edit the vault path in the prompt file to match your vault location
4. Add the prompts location to VS Code settings if needed:
   ```json
   "chat.promptFilesLocations": {
       ".github/prompts": true
   }
   ```

## Customization

### Auto-load (optional)

By default, you type `#` in the chat input and select `obsidian-vault` each time. To make it load automatically in every chat without typing `#`:

1. Open VS Code Settings (`Ctrl+,`)
2. Search for `chat.codeGeneration.instructions`
3. Click **Add Item** and add the path to your prompt file:
   ```
   .github/prompts/obsidian-vault.prompt.md
   ```

Or add it directly to your `settings.json`:
```json
"github.copilot.chat.codeGeneration.instructions": [
    { "file": ".github/prompts/obsidian-vault.prompt.md" }
]
```

Now every Copilot chat session will automatically have your vault context — no `#` needed.

### Add your own note types

Create a new template in `templates/` with YAML frontmatter:

```markdown
---
type: meeting
created: {{date}}
tags: [meeting]
attendees: []
related: []
---

# {{title}}

## Agenda

## Notes

## Action Items
- [ ] 
```

Then update the prompt file's command list to reference the new type.

### Change the folder structure

Edit both the prompt file and `Setup-Vault.ps1` to match your preferred layout. The system is flexible — the prompt file is the contract between you and Copilot.

## Tips

- **Graph View** — Open Obsidian's graph view to see your knowledge network grow with each ingest
- **Daily workflow** — Start each day with "update hot cache" to keep session context fresh
- **Inbox** — Drop quick notes in `inbox/` and periodically ask Copilot to "process inbox"
- **Cross-session** — The hot cache (`wiki/hot.md`) is the key to continuity across chats
- **Multiple vaults** — Create separate prompt files for different vaults (work, personal, learning)

## License

MIT — use it however you want.
