# replica-skill
Purpose: "The Replica skill", eleven Claude skills (MIT) that reverse-engineer an app and rebuild it as the user's own clone, from recon through launch.
Layout: `replica-<name>/SKILL.md` (one folder per skill, plus reference files) · `.claude-plugin/` (plugin + marketplace manifests) · `tests/` (python tests of skill helpers)
Check: `scripts/check.sh` validates that every `replica-*/SKILL.md` exists and opens with frontmatter containing `name` and `description` · Lock: none · Install: none
Cycle overrides: Push: yes · Default branch: main
Invariants / hard limits:
- The skills rebuild what an app does, never what it owns: features and flows, clean-room style; not its code, logo, copy or content. Keep that enforcement in the skills.
Pointers: README.md (install, fine print)
