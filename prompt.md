## First Prompt (Project Setup)

After creating:

/docs
  vision.md
  modules.md
  architecture.md

AI_RULES.md

your first prompt could be:

Please read:

- docs/vision.md
- docs/modules.md
- docs/architecture.md
- AI_RULES.md

Act as a senior Flutter developer.

First, analyze the project and summarize your understanding.

Then propose:
1. Project folder structure
2. Required dependencies
3. Database strategy
4. Riverpod strategy
5. Potential risks

Do not generate code yet.

This is important.

You want Claude to understand the project before touching the keyboard.

## Second Prompt (Architecture)

After reviewing its analysis:

Based on the documentation,
generate the initial Flutter project structure.

Requirements:
- Flutter
- Riverpod
- SQLite
- Material 3
- Feature-first architecture

Do not implement features yet.

Only generate:
- Folder structure
- Navigation setup
- Dependency injection setup
- Database initialization
- Basic theme configuration

Explain all decisions.

Notice:

NO FEATURES YET

You're building the foundation first.

## Third Prompt (Quest Module)

Once the skeleton exists:

Implement Quest Module.

Please review:
- docs/modules.md
- docs/architecture.md
- AI_RULES.md

Scope:
- Create Quest
- Edit Quest
- Delete Quest
- List Quest

Do not implement:
- Character XP updates
- Rewards
- Future modules

Generate code incrementally.
Start with data layer first.

This keeps Claude focused.