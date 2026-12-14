# Technical Design Document (TDD)

## Project: Open-Source Intelligent Nutrition Tracker

### 1. Architectural Overview

The application follows a modular monolithic, offline-first architecture supported by a hybrid food database and a remote AI recognition service.

The system consists of four major components:

- Mobile application.
- Nutrition intelligence engine.
- Open food knowledge base.
- AI photo recognition service.

The offline core operates independently of external AI services.

### 2. Technology Stack

| Component | Technology |
| --- | --- |
| Mobile application | Flutter |
| Programming language | Dart |
| UI framework | Material 3 |
| State management | setState / Riverpod |
| Local database | SQLite + Drift |
| Nutrition engine | Pure Dart |
| Natural-language parser | Dart and regular expressions |
| Data engineering | Python |
| Public food database | GitHub + JSON |
| Recognition backend | FastAPI |
| Food recognition | External multimodal vision API |
| Testing | Flutter Test / Pytest |
| Version control | Git |
| Automated checks | GitHub Actions |
| Distribution | GitHub Releases |

The recognition provider and hosting platform will be selected after feasibility testing.

### 3. System Architecture

```
PUBLIC FOOD KNOWLEDGE BASE

Existing Datasets + Community Contributions
                    |
                    v
       Python Data Engineering Pipeline
                    |
                    v
         Validation and Maintainer Review
                    |
                    v
          Approved GitHub Dataset
                    |
                    v
           Bundled JSON Catalogue
                    |
                    v
              Local SQLite
```

```
MOBILE APPLICATION

Photo / Text / Search / Saved Meals
           |
           v
   Unified Food Candidate Model
           |
           v
     Local Food Matching
           |
           v
      Meal Composer
           |
           v
      Portion Engine
           |
           v
 Nutrition Intelligence Engine
           |
           v
       Local SQLite
           |
           v
    Dashboard and Diary
```

```
PHOTO RECOGNITION SERVICE

Flutter Camera / Gallery
           |
           v
   Image Preprocessing
           |
           v
    HTTPS API Request
           |
           v
     FastAPI Backend
           |
           v
   External Vision Model
           |
           v
 Structured Food Candidates
           |
           v
  Local Matching and Verification
```

All meal input methods converge into the same meal composer and nutrition engine.

### 4. Application Layers

#### 4.1 Presentation Layer

Responsible for Flutter screens, widgets, navigation, user input and displaying nutritional information.

#### 4.2 Application Layer

Coordinates application state, meal composition, validation, repositories and user workflows.

#### 4.3 Domain Layer

Contains independently testable business logic:

- Nutrition engine.
- Portion engine.
- Recipe engine.
- Natural-language parser.
- Food matching.
- Meal validation.
- Nutritional provenance.

#### 4.4 Data Layer

Responsible for database access, repositories, dataset imports, private records and external API communication.

The domain layer must not depend directly on Flutter widgets, SQLite or external AI providers.

### 5. Core Module Design

| Module | Responsibility |
| --- | --- |
| Food Catalogue | Retrieve public and private food records |
| Food Matcher | Resolve canonical names and regional aliases |
| Text Parser | Extract food names, quantities and units |
| Photo Recognition | Retrieve food candidates from images |
| Meal Composer | Confirm and modify meal items |
| Portion Engine | Convert serving quantities into grams |
| Recipe Engine | Calculate ingredient-based nutrition |
| Nutrition Engine | Calculate calories and macronutrients |
| Diary | Save, retrieve, edit and delete meals |
| Saved Meals | Manage reusable meal templates |
| Custom Foods | Manage private food records |
| Dashboard | Display daily nutritional totals |
| Provenance | Explain nutritional sources and assumptions |
| Dataset Manager | Import and version public food data |
| Data Management | Export and delete personal records |

### 6. Unified Food Candidate Model

Text parsing and photo recognition must produce compatible candidate structures.

```
{
  "entry_mode": "photo",
  "items": [
    {
      "label": "Chapati",
      "food_id": null,
      "quantity": 2,
      "unit": "piece",
      "verification_status": "pending"
    },
    {
      "label": "Dal",
      "food_id": null,
      "quantity": null,
      "unit": null,
      "verification_status": "pending"
    }
  ],
  "unresolved_text": []
}
```

Unconfirmed food identities and quantities remain unresolved until verified.

Manual search and saved meals may provide already matched food records but still use the same meal composition workflow.

### 7. Nutrition Intelligence Engine

The engine performs deterministic calculations locally.

**Portion conversion:**

Consumed weight = quantity × grams per serving unit.

**Food nutrition:**

N = nutrient per 100 g × consumed weight / 100.

**Recipe nutrition:**

Total recipe nutrition = sum of ingredient nutritional contributions.

**Recipe portion:**

Portion nutrition = total recipe nutrition × consumed weight / cooked recipe weight.

**Meal and daily nutrition:**

Sum the corresponding nutritional values.

The engine must:

- Reject invalid quantities.
- Preserve unknown nutritional values.
- Support food-specific serving weights.
- Include documented recipe ingredients and cooking oils.
- Round values only for display.
- Preserve nutritional snapshots and provenance.

### 8. Natural-Language Logging

The text parser will use local rule-based processing.

Pipeline:

1. Normalize input.
2. Separate meal phrases.
3. Extract quantities and units.
4. Identify food names.
5. Match foods against SQLite.
6. Return editable food candidates.

Supported examples:

- 2 rotis
- 150g rice
- Half bowl dal
- 2 idlis and 1 katori sambar

Unrecognized information must not be silently discarded or invented.

Advanced NLP and unrestricted conversational understanding are deferred.

### 9. AI Photo Recognition

#### 9.1 Recognition Strategy

Use an existing multimodal vision model rather than training a custom model.

The model identifies visible food items and optionally suggests visible counts.

Nutritional values and portion weights are resolved through the existing local application.

#### 9.2 API Interface

**POST /api/v1/recognize**

Accepts a validated meal image and returns structured food candidates.

Example response:

```
{
  "request_id": "example-request",
  "items": [
    {
      "label": "Chapati",
      "visible_count": 2
    },
    {
      "label": "Dal",
      "visible_count": null
    }
  ]
}
```

**GET /api/v1/health**

Reports recognition service availability.

#### 9.3 Backend Responsibilities

- Validate file type, size and image dimensions.
- Protect vision API credentials.
- Communicate with the selected vision provider.
- Validate structured responses.
- Enforce timeouts, request limits and spending limits.
- Avoid unnecessary image storage.

#### 9.4 Client Responsibilities

- Camera and gallery integration.
- Image resizing and compression.
- Removal of unnecessary metadata.
- Consent before external processing.
- Recognition loading and error states.
- Local database matching.
- User verification and portion adjustment.

#### 9.5 Failure Handling

Network errors, service failures, invalid responses and exceeded quotas must not prevent manual or text-based logging.

Photo recognition is a planned development target, subject to feasibility and release-quality requirements.

### 10. Hybrid Database Architecture

The system uses GitHub as the authoritative source for approved public food data and SQLite as the application's local runtime database.

| Data | Storage |
| --- | --- |
| Approved foods | GitHub + SQLite |
| Recipes and aliases | GitHub + SQLite |
| Nutrition sources | GitHub + SQLite |
| Standard serving units | GitHub + SQLite |
| Private custom foods | SQLite |
| Personalized portions | SQLite |
| Meal history | SQLite |
| Saved meals | SQLite |
| Community submissions | GitHub |

No hosted SQL database is required for the MVP.

FastAPI serves recognition requests and does not store personal meal histories.

### 11. Database Schema

| Table | Main responsibility |
| --- | --- |
| foods | Public and private food records |
| food_aliases | Alternative and regional names |
| nutrition_sources | Sources, licenses and evidence types |
| serving_units | Standard food-specific measurements |
| personal_portions | User-defined serving weights |
| recipes | Standardized recipe information |
| recipe_ingredients | Ingredients and weights |
| meals | Meal timestamps, categories and entry modes |
| meal_items | Consumed foods and nutritional snapshots |
| saved_meals | Reusable meal templates |
| saved_meal_items | Saved food combinations |
| dataset_metadata | Dataset and schema versions |
| settings | Application preferences |

Database integrity rules:

- Stable public food identifiers.
- Separate private food identifiers.
- Foreign key enforcement.
- Transactional meal saves.
- Versioned database migrations.
- Indexed food names, aliases and timestamps.
- Preservation of historical nutritional snapshots.
- Preservation of private records during catalogue changes.

### 12. Food Data Engineering

The data pipeline will use Python to prepare approved nutrition datasets.

```
Source Verification
        ↓
Data Import
        ↓
Normalization
        ↓
Automated Validation
        ↓
Maintainer Review
        ↓
Versioned JSON Dataset
        ↓
Local SQLite Import
```

Suggested scripts:

- import_data.py
- normalize_data.py
- validate_data.py
- build_dataset.py

Every published record must include documented sources and applicable redistribution permissions.

Automated validation should detect invalid nutrients, duplicate identifiers, unsupported serving measurements and suspicious energy inconsistencies.

The initial catalogue targets approximately 50–75 validated records, expandable according to quality and user demand.

### 13. Community Contribution System

Users may create missing foods privately without requiring approval.

Public contributions will be submitted through GitHub issues and pull requests.

Submission types include:

- Missing foods.
- Regional aliases.
- Recipe variations.
- Nutritional corrections.
- Serving measurement improvements.

All public contributions require validation and maintainer approval.

Independent catalogue downloads and direct in-app public submissions remain deferred. Updated catalogues can initially be distributed through application releases.

### 14. Project Repository Structure

```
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
│   ├── foods/
│   ├── recipes/
│   ├── sources/
│   └── schema/
├── scripts/
├── evaluation/
├── docs/
├── .github/
├── LICENSE
├── DATA_LICENSES.md
└── CONTRIBUTING.md
```

Create directories incrementally as their responsibilities become necessary.

### 15. Security and Privacy

- Keep personal nutrition records local by default.
- Do not require user accounts for core functionality.
- Never embed AI provider credentials in Flutter code.
- Use HTTPS for recognition requests.
- Validate external inputs and responses.
- Obtain consent before external image processing.
- Avoid unnecessary image retention.
- Enforce backend request limits and spending controls.
- Keep private data outside the public contribution pipeline.
- Review Android backup behaviour against privacy requirements.

### 16. Testing Strategy

**Unit testing:**

- Nutrition, portion and recipe calculations.
- Text parsing and matching.
- Dataset validation.
- API response validation.

**Integration testing:**

- Meal logging and persistence.
- Dashboard updates.
- Personalized portions and saved meals.
- Private custom foods.
- Photo recognition and fallback.
- Data export and deletion.

**Evaluation:**

- Approximately 20–30 text meal descriptions.
- Approximately 20–30 meal photographs if recognition is enabled.
- Approximately 8–15 diverse beta testers.
- Logging speed, food coverage, recognition quality and correction effort.
- Nutrition calculations checked using measured portions and documented recipes.

### 17. Agentic Development Strategy

Every significant feature follows:

Requirement → Concept learning → Agent planning → Human approval → Implementation → Review → Testing → Learning verification → Git commit.

AI agents may inspect files, implement approved tasks, execute tests and assist debugging.

Architectural changes, data licensing decisions, security decisions and public releases require developer approval.

AGENTS.md defines agent operating rules.

### 18. Development Milestones

- **Week 1:** Flutter prototype, dataset investigation and recognition feasibility.
- **Week 2:** Nutrition engine and food data engineering.
- **Week 3:** Functional offline application.
- **Week 4:** Natural-language logging and initial recognition integration.
- **Week 5:** Recognition completion, explainability, contributions and evaluation.
- **Week 6:** Testing, documentation, licensing review and Android release.

### 19. Technical Constraints

- Six-week development period.
- Beginner mobile development experience.
- Limited development and infrastructure budget.
- Dataset redistribution permissions must be established.
- Recognition depends on provider suitability and operating costs.
- Essential functionality must remain independent of remote services.

### 20. Final Technical Principle

Maintain a simple, modular and testable architecture that supports intelligent meal logging, transparent nutritional calculations and sustainable food data improvement.

Use AI-assisted engineering to accelerate development without compromising understanding, data integrity, privacy or maintainability.