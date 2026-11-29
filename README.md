# alper-skills

Agent skills (SKILL.md format) for GitHub Copilot and Claude Code. Branch `coding`: 32 coding skills plus
humanizer under `skills/`. The full set (47) is on `main`.

Install for Copilot (Windows): copy the folders in `skills/` to `C:\Users\<user>\.copilot\skills\` and restart
VS Code. Details and the list of what was left out: `KURULUM.md`.

Shared rules for Copilot CLI (Windows): clone this repo and run once, with the path to your clone's
`instructions` folder:

```
setx COPILOT_CUSTOM_INSTRUCTIONS_DIRS "C:\path\to\alper-skills\instructions"
```

Open a new terminal; Copilot then loads `instructions/AGENTS.md`. `git pull` updates it.

Many skills come from other authors (superpowers, ponytail, karpathy-guidelines, academic-research-skills,
ui-ux-pro-max and others); each keeps its own license file. This repository is a private copy for personal use.
