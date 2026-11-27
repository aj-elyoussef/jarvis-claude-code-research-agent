# J.A.R.V.I.S. — Autonomous Medical & TCM Research Agent (Claude Code)

A local, file-system-integrated research workspace built for **Claude Code** and the **Model Context Protocol (MCP)** on Windows. J.A.R.V.I.S. reads local PDF libraries, queries academic sources, runs multi-step literature reviews, and exports structured Markdown reports directly to your hard drive.

## Architecture
- **`CLAUDE.md`:** Persistent system memory loaded automatically when Claude Code starts in this workspace.
- **`.mcp.json`:** Connects Claude Code to local filesystem tools and web/academic fetch capabilities.
- **`.claude/skills/`:** Modular workflow definitions for systematic literature reviews and herb-drug interaction audits.
- **`library/`:** Drop local clinical PDFs, textbooks, or trial data here for local RAG-style analysis.
- **`output/`:** Destination folder where J.A.R.V.I.S. saves timestamped Markdown research briefs.

## Prerequisites (Windows)
1. Node.js (LTS) installed on Windows.
2. Claude Code CLI installed (`npm install -g @anthropic-ai/claude-code`).
3. An active Anthropic API key or Claude Pro/Max subscription authenticated via `claude login`.

## Quick Start (PowerShell)
```powershell
git clone https://github.com/YOUR_USERNAME/jarvis-claude-code-research-agent.git
cd jarvis-claude-code-research-agent
.\setup.ps1
claude
```

## Example Prompts Inside Claude Code
- *"Jarvis, run the literature-review skill on electroacupuncture for chemotherapy-induced peripheral neuropathy and save the report to output/."*
- *"Jarvis, audit all PDFs in the library folder and generate a comparative table of sample sizes and primary endpoints."*
- *"Jarvis, run the herb-drug-interaction skill for Panax ginseng and warfarin."*


---
*This is for informational purposes only. For medical advice or diagnosis, consult a professional. AI responses may include mistakes.*
