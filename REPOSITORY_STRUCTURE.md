# Структура репозитория CashflowRU

## Корневая структура

```
CashflowRU/
├── CashflowRU/              # Основной код приложения
├── CashflowRUTests/         # Unit-тесты
├── docs/                    # Документация проекта
├── .gitignore
├── README.md
└── LICENSE
```

## Структура приложения (`CashflowRU/`)

```
CashflowRU/
├── App/
│   └── CashflowRUApp.swift          # Точка входа приложения
│
├── Models/
│   ├── PlayerState.swift            # Состояние игрока
│   ├── Event.swift                  # Модель события
│   ├── DailyRoutine.swift           # Режим дня
│   ├── TurnDuration.swift           # Длительность хода
│   └── GameConfig.swift             # Конфигурация игры
│
├── Views/
│   ├── LifeStateView.swift          # Экран состояния жизни
│   ├── RoutineSelectionView.swift   # Выбор режима дня
│   ├── DurationSelectionView.swift  # Выбор длительности
│   ├── EventView.swift              # Экран события
│   ├── TurnSummaryView.swift        # Итоги хода
│   ├── GameOverView.swift           # Game Over
│   └── Components/                  # Переиспользуемые компоненты
│       ├── MetricBar.swift
│       ├── MetricRow.swift
│       └── RoutineCard.swift
│
├── GameLogic/
│   ├── GameEngine.swift             # Основная игровая логика
│   ├── EfficiencyCalculator.swift   # Расчёт эффективности
│   ├── EventManager.swift           # Управление событиями
│   └── DataManager.swift            # Сохранение/загрузка
│
├── Data/
│   ├── routines.json                # Режимы дня
│   └── events.json                  # События
│
└── Resources/
    └── Assets.xcassets              # Иконки, цвета
```

## Структура документации (`docs/`)

```
docs/
├── 01_product_vision_and_life_time_concept.md
├── 02_core_loop_and_time_mechanics.md
├── 03_event_system_design_overview.md
├── 04_learning_goals_and_event_mapping.md
├── 05_emotional_safety_and_stress_model.md
├── 06_events_catalog_draft.md
├── 07_networking_mechanics.md
├── 08_daily_routines_and_efficiency.md
├── 09_ux_scenario_one_turn.md
├── 10_integration_summary.md
├── 11_mvp_scope.md
├── 12_development_roadmap.md
├── 13_team_tasks.md
│
├── tech/
│   ├── 01_tech_stack_decision.md
│   └── 02_architecture_overview.md
│
├── ux/
│   └── 01_wireframes_description.md
│
├── game_design/
│   └── formulas.md
│
└── learning/
    └── onboarding_script.md
```

## Git workflow

### Ветки

- `main` — стабильная версия (только для релизов)
- `develop` — основная ветка разработки
- `feature/*` — ветки для новых функций
- `bugfix/*` — ветки для исправления багов

### Процесс разработки

1. Создать ветку от `develop`:
   ```bash
   git checkout develop
   git pull
   git checkout -b feature/player-state-model
   ```

2. Разработать функцию

3. Сделать коммит:
   ```bash
   git add .
   git commit -m "feat: add PlayerState model"
   ```

4. Создать Pull Request в `develop`

5. После ревью — мердж

### Формат коммитов

```
<type>: <description>

[optional body]
```

**Types:**
- `feat`: новая функция
- `fix`: исправление бага
- `docs`: изменения в документации
- `style`: форматирование кода
- `refactor`: рефакторинг
- `test`: добавление тестов
- `chore`: обновление зависимостей и т.п.

**Примеры:**
```
feat: add GameEngine with processTurn method
fix: correct efficiency calculation for high stress
docs: update architecture overview
```

## Соглашения по коду

### Swift Style Guide

Следуем [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/)

**Основные правила:**
- Имена переменных: camelCase
- Имена типов: PascalCase
- Отступы: 4 пробела
- Максимальная длина строки: 120 символов

**Пример:**
```swift
struct PlayerState: Codable {
    var age: Int
    var money: Double
    var stress: Double
    
    func updateMetrics(routine: DailyRoutine) {
        // ...
    }
}
```

### Комментарии

```swift
/// Calculates player efficiency based on stress, networking, and sleep.
/// - Parameters:
///   - player: Current player state
///   - routine: Selected daily routine
/// - Returns: Efficiency value between 0.5 and 1.1
func calculateEfficiency(player: PlayerState, routine: DailyRoutine) -> Double {
    // Implementation
}
```

## Тестирование

### Unit-тесты

```swift
import XCTest
@testable import CashflowRU

class GameEngineTests: XCTestCase {
    func testProcessTurnIncreasesStress() {
        let player = PlayerState(/* initial values */)
        let engine = GameEngine(player: player)
        let routine = DailyRoutine.overwork
        
        engine.processTurn(routine: routine, duration: .month)
        
        XCTAssertGreaterThan(engine.player.stress, player.stress)
    }
}
```

### Запуск тестов

```bash
# В Xcode: Cmd + U
# Или через командную строку:
xcodebuild test -scheme CashflowRU
```

## Continuous Integration (будущее)

После спринта 1 настроить GitHub Actions:
- Автоматический запуск тестов при PR
- Проверка code style
- Сборка приложения

