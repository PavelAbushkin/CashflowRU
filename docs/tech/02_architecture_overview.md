# Архитектура приложения

## Общая структура

Приложение построено по принципу **MVVM (Model-View-ViewModel)** с использованием SwiftUI.

## Основные компоненты

### 1. Models (Модели данных)

#### PlayerState
```swift
struct PlayerState: Codable {
    var age: Int              // Возраст в годах
    var month: Int            // Текущий месяц (1-12)
    var money: Double         // Баланс
    var income: Double        // Ежемесячный доход
    var expenses: Double      // Базовые расходы
    var debt: Double          // Долги (ипотека и т.п.)
    
    var stress: Double        // 0-100
    var health: Double        // 0-100
    var relationships: Double // 0-100
    var networking: Double    // 0-100
    var efficiency: Double    // 0.5-1.1
    
    var currentRoutine: DailyRoutine?
    var history: [TurnRecord]
}
```

#### Event
```swift
struct Event: Codable, Identifiable {
    let id: String
    let type: EventType
    let emotionalLevel: EmotionalLevel
    let conditions: EventConditions
    
    let noticedDescription: String
    let noticedChoices: [EventChoice]
    
    let missedDescription: String
    let missedConsequences: EventConsequences
    
    let learningNote: String
}

struct EventConditions {
    var minStress: Double?
    var maxStress: Double?
    var minNetworking: Double?
    var maxNetworking: Double?
    var requiresChild: Bool?
    var requiresDebt: Bool?
    // ... другие условия
}

struct EventChoice {
    let text: String
    let consequences: EventConsequences
}

struct EventConsequences {
    var moneyDelta: Double?
    var stressDelta: Double?
    var healthDelta: Double?
    var relationshipsDelta: Double?
    var networkingDelta: Double?
    var efficiencyMultiplier: Double?
    // ... другие эффекты
}
```

#### DailyRoutine
```swift
struct DailyRoutine: Codable, Identifiable {
    let id: String
    let name: String
    let description: String
    
    let sleepHours: Double
    let workHours: Double
    let familyHours: Double
    let restHours: Double
    let networkingHours: Double
    
    let incomeMultiplier: Double
    let stressPerMonth: Double
    let healthPerMonth: Double
    let relationshipsPerMonth: Double
    let networkingPerMonth: Double
    let baseEfficiency: Double
}
```

### 2. GameLogic (Игровая логика)

#### GameEngine
```swift
class GameEngine: ObservableObject {
    @Published var player: PlayerState
    @Published var currentEvent: Event?
    @Published var gameOver: Bool = false
    
    func processTurn(routine: DailyRoutine, duration: TurnDuration) {
        // 1. Применить режим дня
        applyRoutineEffects(routine, duration)
        
        // 2. Рассчитать эффективность
        calculateEfficiency()
        
        // 3. Обработать события
        processEvents(duration)
        
        // 4. Проверить условия поражения
        checkGameOver()
        
        // 5. Обновить возраст
        updateAge(duration)
    }
    
    private func applyRoutineEffects(_ routine: DailyRoutine, _ duration: TurnDuration) {
        let months = duration.months
        
        // Доход с учётом эффективности
        player.money += player.income * routine.incomeMultiplier * player.efficiency * Double(months)
        
        // Расходы
        player.money -= player.expenses * Double(months)
        player.money -= player.debt * 0.01 * Double(months) // Платёж по долгу
        
        // Метрики
        player.stress += routine.stressPerMonth * Double(months)
        player.health += routine.healthPerMonth * Double(months)
        player.relationships += routine.relationshipsPerMonth * Double(months)
        player.networking += routine.networkingPerMonth * Double(months)
        
        // Ограничения
        player.stress = max(0, min(100, player.stress))
        player.health = max(0, min(100, player.health))
        player.relationships = max(0, min(100, player.relationships))
        player.networking = max(0, min(100, player.networking))
    }
    
    private func calculateEfficiency() {
        var eff = 1.0
        
        // Модификаторы
        if player.stress > 70 { eff -= 0.15 }
        if player.networking < 30 { eff -= 0.1 }
        if player.networking > 60 { eff += 0.1 }
        
        // Хронический недосып (упрощённо)
        if let routine = player.currentRoutine, routine.sleepHours < 6 {
            eff -= 0.1
        }
        
        player.efficiency = max(0.5, min(1.1, eff))
    }
    
    private func processEvents(_ duration: TurnDuration) {
        // Логика выбора событий
        // Короткий ход: показать событие для выбора
        // Длинный ход: применить пропущенные события автоматически
    }
    
    private func checkGameOver() {
        if player.stress > 90 || player.money < -100000 || player.efficiency < 0.5 {
            gameOver = true
        }
    }
}
```

#### EfficiencyCalculator
```swift
struct EfficiencyCalculator {
    static func calculate(player: PlayerState, routine: DailyRoutine) -> Double {
        var efficiency = routine.baseEfficiency
        
        // Стресс
        if player.stress > 70 {
            efficiency -= 0.15
        } else if player.stress > 50 {
            efficiency -= 0.05
        }
        
        // Нетворкинг
        if player.networking > 60 {
            efficiency += 0.1
        } else if player.networking < 30 {
            efficiency -= 0.1
        }
        
        // Недосып
        if routine.sleepHours < 6 {
            efficiency -= 0.1
        }
        
        return max(0.5, min(1.1, efficiency))
    }
}
```

#### EventManager
```swift
class EventManager {
    private let events: [Event]
    
    func getActiveEvents(for player: PlayerState, duration: TurnDuration) -> [Event] {
        return events.filter { event in
            checkConditions(event.conditions, player: player)
        }
    }
    
    private func checkConditions(_ conditions: EventConditions, player: PlayerState) -> Bool {
        // Проверка всех условий активации события
        if let minStress = conditions.minStress, player.stress < minStress {
            return false
        }
        // ... другие проверки
        return true
    }
}
```

### 3. Views (Интерфейс)

#### LifeStateView
```swift
struct LifeStateView: View {
    @ObservedObject var game: GameEngine
    
    var body: some View {
        VStack {
            // Возраст
            Text("Возраст: \(game.player.age) лет")
            
            // Метрики
            MetricRow(name: "Деньги", value: game.player.money, format: .currency)
            MetricBar(name: "Стресс", value: game.player.stress, max: 100, color: .red)
            MetricBar(name: "Здоровье", value: game.player.health, max: 100, color: .green)
            MetricBar(name: "Отношения", value: game.player.relationships, max: 100, color: .blue)
            MetricBar(name: "Нетворкинг", value: game.player.networking, max: 100, color: .purple)
            
            // Кнопка
            Button("Сделать ход") {
                // Переход к выбору режима
            }
        }
    }
}
```

## Поток данных

```
User Action → View → GameEngine → Models → View Update
```

1. Пользователь делает выбор (режим дня, длительность, выбор в событии)
2. View вызывает метод GameEngine
3. GameEngine обновляет PlayerState
4. SwiftUI автоматически обновляет View через @Published/@ObservedObject

## Хранение данных

```swift
class DataManager {
    static func saveGame(_ player: PlayerState) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(player) {
            UserDefaults.standard.set(data, forKey: "savedGame")
        }
    }
    
    static func loadGame() -> PlayerState? {
        guard let data = UserDefaults.standard.data(forKey: "savedGame") else {
            return nil
        }
        let decoder = JSONDecoder()
        return try? decoder.decode(PlayerState.self, from: data)
    }
}
```

## Тестирование

```swift
class GameEngineTests: XCTestCase {
    func testProcessTurn() {
        let player = PlayerState(/* начальные значения */)
        let engine = GameEngine(player: player)
        let routine = DailyRoutine(/* режим баланса */)
        
        engine.processTurn(routine: routine, duration: .month)
        
        XCTAssertEqual(engine.player.stress, 42) // 40 + 2
        // ... другие проверки
    }
}
```

