# CashflowRU - Проект

## Как запустить

### Вариант 1: Создать Xcode проект вручную

1. Откройте Xcode
2. File → New → Project
3. Выберите **macOS** → **App**
4. Название: `CashflowRU`
5. Interface: **SwiftUI**
6. Language: **Swift**
7. Сохраните проект в папку `CashflowRU/`

8. Скопируйте файлы из `CashflowRU/CashflowRU/` в созданный проект:
   - `App/CashflowRUApp.swift` → в проект
   - `Models/` → в проект
   - `Views/` → в проект
   - `GameLogic/` → в проект

9. Запустите проект (Cmd + R)

### Вариант 2: Использовать Swift Package Manager

Проект можно собрать как Swift Package, но для UI нужен Xcode проект.

## Структура

```
CashflowRU/
├── App/
│   └── CashflowRUApp.swift
├── Models/
│   ├── PlayerState.swift
│   ├── DailyRoutine.swift
│   └── TurnDuration.swift
├── Views/
│   └── LifeStateView.swift
└── GameLogic/
    └── GameEngine.swift
```

## Что уже работает

✅ Базовая модель данных (PlayerState, DailyRoutine, TurnDuration)  
✅ GameEngine с логикой обработки ходов  
✅ Экран состояния жизни (LifeStateView)  
✅ 4 режима дня (переработки, баланс, учёба+работа, отдых)  
✅ Расчёт эффективности  
✅ Условия поражения  

## Что дальше

1. Создать экран выбора режима дня (RoutineSelectionView)
2. Создать экран выбора длительности (DurationSelectionView)
3. Создать экран итогов хода (TurnSummaryView)
4. Добавить систему событий

