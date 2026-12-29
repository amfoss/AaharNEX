# Project Overview

## Open-Source Intelligent Nutrition Tracker

### 1. Introduction

AaharNEX is an open-source, offline-first smart nutrition tracker with particular emphasis on Indian food, regional cuisines; offering AI food recognition, Hinglish meal logging, personalized portions & ICMR-validated accuracy for Bharat

The application combines AI-assisted photo recognition, natural-language meal logging, personalized portion measurements, deterministic nutritional calculations and a community-driven food knowledge base.

### 2. Problem Statement

Existing nutrition tracking applications face several limitations:

- Time-consuming and repetitive manual meal logging.
- Insufficient coverage of regional Indian and homemade foods.
- Inaccurate assumptions about household serving sizes.
- Variations in ingredients and cooking methods.
- Limited transparency regarding nutritional estimates.
- Insufficient opportunities for community-driven food data improvement.

The core technical challenge is transforming unstructured meal images and descriptions into reliable nutritional records while addressing food identity, portion size and recipe composition uncertainties.

### 3. Proposed Solution

Develop an intelligent, offline-first nutrition tracking application that:

- Identifies foods through AI-assisted photo recognition and natural-language processing.
- Matches identified foods against a local food catalogue.
- Allows users to verify foods and personalize portions.
- Calculates nutritional values using documented food data.
- Expands food coverage through reviewed community contributions.

The application maintains transparency throughout the nutritional calculation process and keeps essential functionality available offline.

### 4. Target Users

- Individuals consuming Indian and homemade meals.
- Health-conscious individuals and fitness enthusiasts.
- Working professionals.
- Students and hostel residents.
- Individuals seeking convenient nutritional awareness.

### 5. Key Features

**Mandatory MVP:**

- Intelligent natural-language meal logging.
- Manual food search and logging.
- Personalized serving measurements.
- Calorie and macronutrient tracking.
- Basic recipe-based nutritional calculations.
- Private custom foods.
- Saved meals and quick re-logging.
- Nutrition dashboard and meal diary.
- Hybrid food database.
- Community-driven food data contributions.
- Transparent nutritional estimates.
- Personal data export and deletion.
- Offline functionality.

**Planned Development Target:**

- AI-assisted multi-food photo recognition.
- Camera and gallery integration.
- Secure recognition service.
- Food verification and correction.

Photo recognition is subject to early feasibility assessment. The offline core remains independently releasable.

### 6. Technology Stack

| Component | Technology |
| --- | --- |
| Mobile Application | Flutter and Dart |
| Local Database | SQLite + Drift |
| Nutrition Engine | Pure Dart |
| Natural-Language Processing | Dart, regex and dictionaries |
| Photo Recognition | Existing multimodal vision API |
| Recognition Backend | FastAPI |
| Data Engineering | Python |
| Public Food Knowledge Base | GitHub + JSON |
| Version Control | Git and GitHub |
| Distribution | GitHub Releases |

### 7. System Architecture

The application follows a modular, offline-first architecture with a hybrid food database.

Photo recognition, text logging, manual search and saved meals converge into a unified meal composer.

**Workflow:**

Meal Input → Food Identification → Database Matching → User Verification → Portion Adjustment → Nutrition Calculation → Local Storage → Dashboard.

Public food data is maintained through GitHub, while personal nutritional records remain stored locally in SQLite.

### 8. Product Differentiation

- Indian-first food coverage.
- Multiple intelligent meal input methods.
- Personalized food-specific serving measurements.
- Deterministic and explainable nutrition calculations.
- Open, community-driven food knowledge base.
- Offline-first functionality and personal data ownership.

The differentiation lies in combining these capabilities within a single accessible, open-source product.

### 9. Development Approach

The project follows specification-driven, human-in-the-loop agentic development combined with project-based learning and PRIMM.

AI agents assist with technical planning, implementation, debugging, testing and documentation.

The developer retains responsibility for technical understanding, architectural decisions, code verification and product quality.

### 10. Development Timeline

| Week | Objective |
| --- | --- |
| 1 | Flutter fundamentals, prototype and AI feasibility assessment |
| 2 | Nutrition engine and food data engineering |
| 3 | Local database and functional offline application |
| 4 | Natural-language logging and initial photo integration |
| 5 | Recognition completion, community contributions and evaluation |
| 6 | Testing, documentation and Android release |

**Duration:** 6 weeks.

**Development Budget:** 126 scheduled hours and 24 contingency hours.

### 11. Expected Outcomes

- A functional open-source Android nutrition tracking application.
- A validated and expandable Indian food catalogue.
- Intelligent and transparent meal logging.
- A moderated community contribution mechanism.
- A publicly available source code repository and signed Android APK.
- Practical experience in mobile development, software architecture, data engineering, API integration, testing and agentic development.

### 12. Project Objective

Build a practical, maintainable and publicly usable nutrition tracking application while developing independent software engineering abilities through structured agentic development.

The long-term vision is to establish an accessible and continuously improving open food intelligence ecosystem.
