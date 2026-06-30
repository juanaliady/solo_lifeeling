# Architecture

## Technology Stack

Frontend:

* Flutter

State Management:

* Riverpod

Database:

* SQLite

Design System:

* Material 3

## Architecture Style

Feature-First Architecture

Folder Structure:

lib/
├── core/
├── shared/
├── features/
│   ├── quest/
│   ├── profile/
│   └── settings/

## Feature Structure

Each feature contains:

feature/
├── data/
├── domain/
├── presentation/

### data

Responsibilities:

* SQLite access
* Repository implementations
* DTOs

### domain

Responsibilities:

* Entities
* Business rules
* Use cases

### presentation

Responsibilities:

* Screens
* Widgets
* Riverpod providers

## Database Design

Tables:

### quests

Fields:

* id
* name
* start_date
* end_date
* category
* xp
* reward
* description
* status
* created_at
* updated_at

### character

Fields:

* id
* name
* avatar
* level
* current_xp

## Non-Functional Requirements

Maintainability:

* Prefer small files
* Single Responsibility Principle

Scalability:

* New modules should be added without modifying existing modules

Performance:

* Avoid unnecessary widget rebuilds
* Use lazy loading when appropriate

Testing:

* Structure code to support future unit tests
