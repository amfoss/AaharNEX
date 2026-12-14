# System Architecture

## Project: Open-Source Intelligent Nutrition Tracker

**Architecture:** Modular Monolith, Offline-First, Hybrid Database  
**Platform:** Android (Flutter)  
**Development Approach:** Specification-Driven Agentic Development

## 1. Architectural Objectives

- Maintain a simple, modular and maintainable system.
- Keep essential functionality independent of internet connectivity.
- Separate business logic from user interfaces and data storage.
- Support multiple meal input methods through a unified workflow.
- Ensure transparent and reproducible nutritional calculations.
- Maintain separation between public food data and private user records.
- Integrate AI recognition without making the core application dependent on AI.

## 2. High-Level System Architecture

The system consists of four major components:

| Component | Responsibility |
|---|---|
| Mobile Application | User interaction, meal logging and local storage |
| Nutrition Intelligence Engine | Food matching, portions and nutritional calculations |
| Public Food Knowledge Base | Food datasets, validation and community contributions |
| AI Recognition Service | External photo-based food identification |

```text
                 USER
                   │
                   ▼
          FLUTTER APPLICATION
                   │
        ┌──────────┴──────────┐
        │                     │
   Local Processing      Photo Recognition
        │                     │
        │                 FastAPI
        │                     │
        │                Vision Model
        │                     │
        └──────────┬──────────┘
                   │
             Food Matching
                   │
             Meal Composer
                   │
          Nutrition Intelligence
                   │
              SQLite Database
                   ▲
                   │
            Bundled JSON Data
                   ▲
                   │
          GitHub Food Catalogue
                   ▲
                   │
          Python Data Pipeline
                   ▲
                   │
       Datasets + Contributions
```

## 3. Technology Architecture

| Layer | Technology |
|---|---|
| Presentation | Flutter, Material 3 |
| Application Logic | Dart |
| State Management | setState, Riverpod if required |
| Domain Logic | Pure Dart |
| Local Persistence | SQLite + Drift |
| Public Data Storage | GitHub + JSON |
| Data Engineering | Python |
| Recognition Backend | FastAPI |
| AI Recognition | External multimodal vision API |
| Testing | Flutter Test, Pytest |
| CI/CD | GitHub Actions |
| Distribution | GitHub Releases |

Vision provider and hosting platform selection depend on feasibility testing.

## 4. Mobile Application Architecture

The Flutter application follows a layered modular monolith.

```text
┌────────────────────────────────┐
│       Presentation Layer       │
│  Screens, Widgets, Navigation  │
└───────────────┬────────────────┘
                │
┌───────────────▼────────────────┐
│       Application Layer        │
│  State, Workflows, Coordination│
└──────────┬─────────────┬───────┘
           │             │
┌──────────▼───────┐ ┌───▼──────────────┐
│   Domain Layer   │ │    Data Layer    │
│   Business Logic │ │  Repositories    │
│   Calculations   │ │  SQLite / APIs   │
└──────────────────┘ └──────────────────┘
```

### 4.1 Presentation Layer

Responsible for:

- Screens and reusable widgets.
- Navigation.
- User input.
- Displaying nutritional information.
- Loading and error states.

### 4.2 Application Layer

Responsible for:

- Application state management.
- Coordinating meal logging workflows.
- Connecting domain logic with repositories.
- Managing verification and application-level validation.

### 4.3 Domain Layer

Contains independently testable business logic:

- Nutrition engine.
- Portion engine.
- Recipe engine.
- Natural-language parser.
- Food matching.
- Meal validation.
- Nutritional provenance.

The domain layer must remain independent of Flutter widgets, SQLite implementations and external AI services.

### 4.4 Data Layer

Responsible for:

- SQLite database access.
- Data repositories.
- Public dataset imports.
- Private data persistence.
- Remote recognition API communication.

## 5. Unified Meal Logging Architecture

All input methods converge into a shared meal composition workflow.

```text
Photo Input ──► AI Recognition ──┐
                                │
Text Input ───► Local Parser ────┤
                                ├──► Food Candidates
Manual Search ──────────────────┤          │
                                │          ▼
Saved Meals ────────────────────┘     Food Matching
                                          │
                                          ▼
                                    Meal Composer
                                          │
                                    User Verification
                                          │
                                     Portion Engine
                                          │
                                    Nutrition Engine
                                          │
                                      Meal Storage
                                          │
                                  Dashboard and Diary
```

Photo and text inputs produce unresolved or partially resolved food candidates. Manual search and saved meals may provide already matched food records.

All methods require appropriate portion confirmation before saving nutritional records.

## 6. Nutrition Intelligence Architecture

The nutrition intelligence engine consists of interconnected modules.

| Module | Responsibility |
|---|---|
| Text Parser | Extract food names, quantities and units |
| Food Matcher | Resolve canonical names and regional aliases |
| Portion Engine | Convert quantities into gram weights |
| Recipe Engine | Calculate recipe-based nutritional values |
| Nutrition Engine | Calculate calories and macronutrients |
| Provenance Module | Explain sources, measurements and assumptions |
| Meal Validator | Validate identities, portions and required information |

### Calculation Flow

```text
Verified Food Record
         │
         ▼
Quantity + Serving Unit
         │
         ▼
    Portion Engine
         │
         ▼
    Consumed Weight
         │
         ▼
 Food or Recipe Nutrition
         │
         ▼
   Nutrition Calculation
         │
         ▼
 Meal Nutritional Snapshot
```

The AI model does not directly determine final nutritional values.

Unknown nutrients remain null, and affected totals are marked incomplete.

## 7. Hybrid Database Architecture

The architecture uses GitHub as the authoritative public food knowledge base and SQLite as the local runtime database.

```text
            PUBLIC DATA
                │
    GitHub Food Knowledge Base
                │
        Versioned JSON Data
                │
         Bundled App Assets
                │
                ▼
        LOCAL SQLITE DATABASE
        ┌────────────────────┐
        │ Public Food Data   │
        │                    │
        │ Private User Data  │
        └────────────────────┘
                ▲
                │
          User Interaction
```

### 7.1 Public Food Data

- Approved foods.
- Regional aliases.
- Standard serving measurements.
- Recipes and ingredients.
- Nutrition sources.
- Dataset versions.

### 7.2 Private User Data

- Custom foods.
- Personalized portions.
- Meal history.
- Saved meals.
- Nutritional snapshots.
- Application settings.

Public and private records are logically separated within a single SQLite database.

Private information is never automatically transferred to GitHub.

### 7.3 Database Integrity

- Stable public and private identifiers.
- Foreign key enforcement.
- Transactional meal saves.
- Versioned schema migrations.
- Historical nutritional snapshots.
- Preservation of private records during catalogue changes.

No hosted SQL database is required for the MVP.

## 8. Database Entity Relationships

```text
nutrition_sources
        │
        ▼
      foods
        │
        ├── food_aliases
        ├── serving_units
        ├── personal_portions
        ├── meal_items
        └── saved_meal_items

recipes
   │
   └── recipe_ingredients ──► foods

meals
   │
   └── meal_items ──────────► foods

saved_meals
   │
   └── saved_meal_items ────► foods

Independent supporting tables:
- dataset_metadata
- settings
```

### Main Relationships

| Parent | Related Entity | Relationship |
|---|---|---|
| Nutrition source | Foods | One-to-many |
| Food | Aliases | One-to-many |
| Food | Serving units | One-to-many |
| Food | Personal portions | One-to-many |
| Recipe | Recipe ingredients | One-to-many |
| Meal | Meal items | One-to-many |
| Saved meal | Saved meal items | One-to-many |
| Food | Meal items | One-to-many |

Each meal item stores nutritional values and provenance snapshots to preserve historical consistency.

## 9. Food Data Engineering Architecture

```text
Existing Nutrition Datasets
             +
    Community Contributions
             │
             ▼
     Source Verification
             │
             ▼
      Python Data Import
             │
             ▼
       Normalization
             │
             ▼
     Automated Validation
             │
             ▼
      Maintainer Review
             │
             ▼
      Approved Catalogue
             │
             ▼
      Versioned GitHub JSON
             │
             ▼
       Flutter App Bundle
             │
             ▼
       Local SQLite Import
```

### Data Processing Rules

- Verify redistribution permissions.
- Normalize nutrients per 100 g.
- Preserve preparation states and sources.
- Detect duplicate and invalid records.
- Flag nutritional inconsistencies.
- Require maintainer approval before publication.

The initial dataset targets approximately 50–75 approved food records.

## 10. AI Photo Recognition Architecture

AI recognition operates as an isolated external service.

```text
Flutter Application
        │
        ▼
 Camera / Gallery
        │
        ▼
 Image Preprocessing
        │
        ▼
   User Consent
        │
        ▼
   HTTPS Request
        │
        ▼
 FastAPI Backend
        │
        ▼
 External Vision Model
        │
        ▼
 Response Validation
        │
        ▼
 Structured Food Candidates
        │
        ▼
 Local Food Matching
        │
        ▼
 Meal Composer
```

### Client Responsibilities

- Capture or select photographs.
- Resize and compress images.
- Remove unnecessary metadata.
- Obtain consent.
- Send recognition requests.
- Handle responses and failures.
- Match foods locally.
- Allow verification and correction.

### Backend Responsibilities

- Validate uploaded images.
- Protect API credentials.
- Communicate with the vision provider.
- Validate structured responses.
- Enforce request and spending limits.
- Handle provider failures and timeouts.
- Avoid unnecessary image retention.

### API Interfaces

| Endpoint | Responsibility |
|---|---|
| POST /api/v1/recognize | Identify visible food items |
| GET /api/v1/health | Report service availability |

The service returns food labels and optional visible counts, not authoritative nutritional values or exact consumed weights.

## 11. Online and Offline Boundaries

| Functionality | Internet Required |
|---|---|
| Manual food logging | No |
| Natural-language logging | No |
| Nutrition calculations | No |
| Food search | No |
| Personalized portions | No |
| Dashboard and diary | No |
| Custom foods | No |
| Saved meals | No |
| Personal data export | No |
| AI photo recognition | Yes |
| Public community contributions | Yes |

If photo recognition is unavailable, the application continues functioning through manual and text-based logging.

## 12. Security and Privacy Architecture

```text
ON DEVICE
- Meal history
- Personalized portions
- Custom foods
- Saved meals
- Nutrition calculations

EXTERNAL RECOGNITION SERVICE
- User-approved meal photograph
- Temporary recognition processing
- Structured food candidates

PUBLIC GITHUB REPOSITORY
- Approved food data
- Source references
- Community contributions
- Application source code
```

Security requirements:

- HTTPS communication.
- Server-side API credentials.
- Validated image uploads and AI responses.
- Explicit consent for external processing.
- Request and spending controls.
- No compulsory user accounts.
- No automatic sharing of private nutritional records.
- No unnecessary image retention.

## 13. Deployment Architecture

```text
             GitHub Repository
                    │
          GitHub Actions Checks
                    │
       ┌────────────┴────────────┐
       │                         │
 Android Release           Recognition Backend
       │                         │
   Signed APK              Hosting Platform
       │                         │
 GitHub Releases              Vision API
       │                         │
       ▼                         │
  User's Android Device ◄────────┘
       │
 Local SQLite Database
```

The Android application is distributed through GitHub Releases.

The recognition backend is deployed separately if feasibility and security requirements are satisfied.

The public food catalogue remains version-controlled on GitHub and is initially distributed through application releases.

## 14. Repository Architecture

```text
nutrition-tracker/
├── AGENTS.md
├── README.md
├── app/
│   ├── lib/
│   │   ├── core/
│   │   │   ├── models/
│   │   │   ├── nutrition/
│   │   │   ├── portions/
│   │   │   ├── recipes/
│   │   │   ├── parsing/
│   │   │   └── matching/
│   │   ├── data/
│   │   │   ├── database/
│   │   │   ├── repositories/
│   │   │   ├── dataset/
│   │   │   └── remote/
│   │   ├── features/
│   │   ├── shared/
│   │   └── main.dart
│   ├── assets/data/
│   └── test/
├── backend/
│   ├── app/
│   └── tests/
├── data/
├── scripts/
├── evaluation/
├── docs/
├── .github/
├── LICENSE
├── DATA_LICENSES.md
└── CONTRIBUTING.md
```

Directories should be introduced incrementally as implementation requires them.

## 15. Architectural Decisions

| Decision | Reason |
|---|---|
| Modular monolith | Reduce complexity within six weeks |
| Flutter | Cross-platform development foundation |
| SQLite + Drift | Reliable offline relational storage |
| GitHub + JSON | Transparent, version-controlled public data |
| Pure Dart nutrition engine | Reproducible and independently testable calculations |
| Rule-based local parser | Low cost, privacy and offline availability |
| Existing vision API | Avoid custom AI model training |
| FastAPI | Isolate recognition and protect credentials |
| Unified meal composer | Avoid duplicate logging and calculation workflows |
| Human verification | Reduce food identity and portion errors |
| No hosted SQL database | Minimize infrastructure and maintenance |
| Agentic development | Accelerate implementation with human oversight |

## 16. Architecture Principles

- Keep the core application independent of remote services.
- Maintain clear module responsibilities.
- Reuse existing components across logging methods.
- Separate deterministic calculations from probabilistic AI recognition.
- Preserve public and private data boundaries.
- Avoid premature abstraction and unnecessary infrastructure.
- Introduce architectural changes only when justified.
- Review significant AI-generated architectural changes before acceptance.

The architecture must remain simple enough to implement within six weeks while providing a maintainable foundation for future product development.
