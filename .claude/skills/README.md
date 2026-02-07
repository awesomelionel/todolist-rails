# Skills for Claude

This folder holds **agent skills**: markdown instructions that teach the AI how to do specific tasks in this project.

## Format

Each skill is a directory with a `SKILL.md` file:

```
skill-name/
├── SKILL.md              # Required – YAML frontmatter + instructions
├── reference.md          # Optional – extra docs
└── scripts/              # Optional – helper scripts
```

**SKILL.md** must start with frontmatter:

```yaml
---
name: skill-name
description: What the skill does and when to use it (third person, specific).
---
```

Then add clear instructions, examples, and workflows in the body.

## Making Cursor use these skills

Cursor loads skills from **`.cursor/skills/`**, not `.claude/skills/`. To use these in Cursor:

- Copy or symlink skill folders into **`.cursor/skills/`**, or
- Move this content to `.cursor/skills/` and use that as the single source.

Same SKILL.md format works in both places.
