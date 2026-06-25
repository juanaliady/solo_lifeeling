# AI_RULES.md

## Project Overview

Project Name: Solo Lifeeling

Purpose:
A personal gamified productivity application.

Target:
Personal use.

Current MVP:

* Quest Module
* Character Module

Future Modules:

* Rewards
* Statistics
* AI Assistant

---

## Technology Stack

* Flutter
* Dart
* Riverpod
* SQLite
* Material 3

Do not introduce other state management solutions unless explicitly requested.

---

## Architecture

Use feature-first architecture.

Folder structure:

lib/
├── core/
├── shared/
├── features/
│   ├── quest/
│   ├── profile/
│   └── settings/

Each feature should contain:

* data
* domain
* presentation

---

## UI Guidelines

* Mobile-first
* Material 3
* Dark mode supported
* Clean and minimal
* Productivity-focused
* Avoid cartoon-style gaming UI

---

## Coding Standards

* Single Responsibility Principle
* Avoid large files
* Prefer composition over inheritance
* Strong typing
* Null safety enabled

---

## Database Rules

Use SQLite.

Do not hardcode data.

Create repositories for database access.

UI should never directly access SQLite.

---

## State Management Rules

Use Riverpod.

Do not introduce:

* Bloc
* GetX
* Provider

unless explicitly requested.

---

## Performance Rules

* Avoid unnecessary rebuilds
* Use const constructors where possible
* Lazy load data when appropriate

---

## AI Instructions

Before generating code:

1. Review project architecture.
2. Reuse existing patterns.
3. Do not create duplicate implementations.
4. Do not introduce new frameworks.
5. Explain major architectural decisions.
