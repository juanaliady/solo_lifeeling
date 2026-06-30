# Wireframes

## Navigation

Bottom Navigation:

[ Quest ] [ Profile ]

---

## Screen: Quest List

Purpose:
Display all active quests and allow quick completion.

Layout:

+--------------------------------------------------+
| Avatar | Level 5                                |
| XP: 230 / 300                                   |
| [==========------]                              |
+--------------------------------------------------+

Active Quest

+--------------------------------------------------+
| Learn Flutter                                    |
| Category: Knowledge                              |
| XP: +100                                         |
| Status: Active                                   |
| Due: 2026-06-30                                  |
| [Complete]                                       |
+--------------------------------------------------+

+--------------------------------------------------+
| Exercise 30 Minutes                              |
| Category: Health                                 |
| XP: +50                                          |
| Status: Active                                   |
| Due: Today                                       |
| [Complete]                                       |
+--------------------------------------------------+

```
                     (+) Floating Action Button
```

Actions:

* Tap card → Edit Quest
* Tap Complete → Complete Quest
* Tap + → Create Quest

---

## Screen: Create / Edit Quest

Purpose:
Create or update a quest.

Layout:

+--------------------------------------------------+
| Create Quest                                     |
+--------------------------------------------------+

Name *
[____________________________]

Start Date *
[ 2026-06-25 ]

End Date
[ Optional ]

Category *
[ Work ▼ ]

XP Reward *
[ 100 ]

Reward
[ Watch Movie ]

Description
[****************************]
[****************************]

```
            [ Save Quest ]
```

Actions:

* Save creates new quest
* Save updates existing quest when editing

---

## Screen: Profile

Purpose:
Display player progression.

Layout:

+--------------------------------------------------+
| Avatar                                           |
| Juan                                             |
| Level 5                                          |
+--------------------------------------------------+

XP Progress

230 / 300 XP

[==========------]

Statistics

Completed Quests: 24

Actions:

* View progress
* Change avatar (future)

---

## Design Guidelines

Theme:

* Dark Mode

Style:

* Modern
* Minimal
* Productivity focused

Avoid:
* Excessive animations

Inspiration:

* Clean task management apps
* Material 3 design language

Goal:
User should be able to:

1. See quests quickly
2. Complete quests quickly
3. Understand XP progress immediately
