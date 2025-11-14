# Решение по технологическому стеку

## Выбор: Swift + SwiftUI

### Причины выбора

1. **Нативность для macOS и iOS**
   - Одна кодовая база для обеих платформ
   - Лёгкое портирование с macOS на iOS
   - Нативный опыт пользователя

2. **SwiftUI для быстрого прототипирования**
   - Декларативный UI
   - Быстрая разработка интерфейсов
   - Встроенная поддержка анимаций

3. **Производительность**
   - Нативная производительность
   - Оптимизация под Apple Silicon

4. **Экосистема**
   - Хорошая документация
   - Большое сообщество
   - Интеграция с Xcode

5. **Не нужен бекенд на старте**
   - Всё работает локально
   - Простое хранение данных (UserDefaults/JSON)

### Альтернативы (рассмотрены и отклонены)

**Flutter Desktop:**
- ✅ Кросс-платформенность
- ❌ Менее нативный опыт на macOS
- ❌ Больше overhead для простого прототипа

**Unity:**
- ✅ Мощный движок для игр
- ❌ Избыточен для текстовой игры
- ❌ Сложнее UI для бизнес-логики

**React Native:**
- ❌ Плохая поддержка macOS Desktop
- ❌ Не подходит для нашего случая

## Инструменты разработки

- **IDE:** Xcode 15+
- **Язык:** Swift 5.9+
- **UI Framework:** SwiftUI
- **Версионирование:** Git (GitHub/GitLab)
- **Управление зависимостями:** Swift Package Manager
- **Тестирование:** XCTest

## Требования к окружению

- **macOS:** 13.0+ (Ventura)
- **Xcode:** 15.0+
- **Swift:** 5.9+

## Структура проекта

```
CashflowRU/
├── CashflowRU/
│   ├── App/
│   │   └── CashflowRUApp.swift
│   ├── Models/
│   │   ├── PlayerState.swift
│   │   ├── Event.swift
│   │   ├── DailyRoutine.swift
│   │   └── GameConfig.swift
│   ├── Views/
│   │   ├── LifeStateView.swift
│   │   ├── RoutineSelectionView.swift
│   │   ├── DurationSelectionView.swift
│   │   ├── EventView.swift
│   │   └── TurnSummaryView.swift
│   ├── GameLogic/
│   │   ├── GameEngine.swift
│   │   ├── EfficiencyCalculator.swift
│   │   └── EventManager.swift
│   ├── Data/
│   │   ├── events.json
│   │   └── routines.json
│   └── Resources/
│       └── Assets.xcassets
├── CashflowRUTests/
└── README.md
```

## Хранение данных

**MVP (локально):**
- UserDefaults для настроек
- JSON файлы для игровых данных
- Codable для сериализации

**Будущее:**
- iCloud для синхронизации между устройствами
- Core Data для сложных запросов (если понадобится)

