# AI StudyMate

AI StudyMate is a portfolio-grade Flutter concept for students who want AI-assisted studying in one place. The app is positioned as a smart revision companion that turns raw notes into summaries, quizzes, and flashcards with a clean, mobile-first experience.

## Product Idea

Students usually collect notes in messy formats and lose time converting them into something useful. AI StudyMate focuses on that gap:

- convert lecture notes into concise revision summaries
- generate quiz questions from imported study material
- create flashcards for spaced repetition
- surface active modules so studying feels guided instead of scattered

## Main Flow

1. Open dashboard
2. Continue from active study modules
3. Open AI summary screen
4. Practice with generated quiz questions
5. Revise with flashcards

## Screens Included

- Dashboard with active study modules
- AI Summary output
- Quiz Generator
- Flashcards review

## Architecture

- `core/`: theme, constants, utilities, service stubs, error and network layers
- `data/`: models, repositories, and data sources
- `domain/`: entities, repositories, and use cases
- `presentation/`: auth flow, home screen, widgets, and providers
- `controllers/`, `screens/`, `widgets/`: app-specific study flow pieces
- `routes/`, `config/`, `l10n/`: navigation, app config, and localization structure

## Highlights

- clear app identity instead of a generic CRUD example
- layered Flutter project structure
- distinct study workflow with multiple screens
- visual screenshot assets included in the repo
- believable feature set for a student productivity product

## Screenshots

![AI StudyMate Home](assets/screenshots/ai_studymate_home.svg)
![AI StudyMate Summary](assets/screenshots/ai_studymate_summary.svg)
