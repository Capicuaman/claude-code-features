#!/bin/bash
# Run this from inside your cloned repo folder after `gh auth login`
# Usage: bash create-issues.sh

REPO="calicuaman/claude-code-features"  # <-- change this

gh issue create --repo $REPO \
  --title "Feature: CLAUDE.md — Persistent Project Briefing" \
  --body "## Overview
Add a well-documented \`CLAUDE.md\` file to the repo root that Claude Code reads at the start of every session.

## Tasks
- [ ] Define coding standards (language, style, line length)
- [ ] Document architecture decisions
- [ ] List preferred libraries
- [ ] Add a review checklist Claude should follow before finishing any task
- [ ] Add a list of things to avoid

## Reference
See \`CLAUDE.md\` in the repo root for a starter template."

gh issue create --repo $REPO \
  --title "Feature: Plan Mode — Document Best Practices" \
  --body "## Overview
Document how to use Claude Code's Plan Mode effectively so Claude outlines its approach before making any changes.

## Tasks
- [ ] Add example prompts that trigger planning behavior
- [ ] Document how to review and adjust the plan before confirming
- [ ] Add to \`docs/features.md\`
- [ ] Add a tip about using Plan Mode for risky or large refactors

## Notes
Plan Mode prevents irreversible changes by letting you confirm the approach first."

gh issue create --repo $REPO \
  --title "Feature: Hooks — Automated Triggers" \
  --body "## Overview
Expand the hooks documentation and add real working config examples.

## Tasks
- [ ] Document all available hook points (pre-tool-use, post-edit, pre-bash, etc.)
- [ ] Add example: lint after every file edit
- [ ] Add example: run related tests after source file changes
- [ ] Add example: block dangerous shell commands
- [ ] Add example: notify on session end

## Reference
See \`examples/hooks.md\` for the current draft."

gh issue create --repo $REPO \
  --title "Feature: Custom Slash Commands" \
  --body "## Overview
Build out a library of reusable slash commands for common team workflows.

## Tasks
- [ ] \`/review-pr\` — review staged changes against coding standards
- [ ] \`/deploy-staging\` — pre-deploy checks + deploy
- [ ] \`/write-tests\` — generate tests for a given file
- [ ] \`/summarize-changes\` — summarize git diff in plain English
- [ ] Document how to create custom slash commands in \`docs/features.md\`

## Reference
Commands live in \`.claude/commands/\`"

gh issue create --repo $REPO \
  --title "Feature: MCP — External Tool Integrations" \
  --body "## Overview
Add MCP (Model Context Protocol) configuration examples for connecting Claude Code to external services.

## Tasks
- [ ] Google Drive integration example
- [ ] Jira integration example
- [ ] Slack integration example
- [ ] Custom API server example
- [ ] Document security best practices (no hardcoded keys)

## Reference
See \`examples/mcp-config.md\` for the current draft."

gh issue create --repo $REPO \
  --title "Feature: Multi-Agent / Subagent Workflows" \
  --body "## Overview
Document and demonstrate how to use Claude Code subagents for parallel development tasks.

## Tasks
- [ ] Full-stack parallel build example (frontend + backend agents)
- [ ] Test + refactor in parallel example
- [ ] Research + implement example
- [ ] Document best practices (scoping, avoiding file conflicts)
- [ ] Add tips for merging subagent output

## Reference
See \`examples/multi-agent.md\` for the current draft."

gh issue create --repo $REPO \
  --title "Feature: Checkpoints & Rewind" \
  --body "## Overview
Document Claude Code's automatic checkpoint system and how to use the rewind feature safely.

## Tasks
- [ ] Explain how checkpoints are created automatically before each change
- [ ] Document how to rewind (Esc x2 or \`/rewind\`)
- [ ] Add tips on when to manually trigger a checkpoint
- [ ] Add a warning about what rewind does and doesn't cover
- [ ] Add to \`docs/features.md\`"

echo "✅ All issues created! Visit https://github.com/$REPO/issues to see them."

